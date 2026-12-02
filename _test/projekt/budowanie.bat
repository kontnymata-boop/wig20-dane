@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==============================================
echo   RadMat GPW - budowanie aplikacji APK
echo ==============================================
where cordova >nul 2>nul
if errorlevel 1 goto brakcordovy
if exist "platforms\android" goto buduj
echo.
echo Pierwsze uruchomienie: dodaje platforme Android - to potrwa kilka minut...
call cordova platform add android@15.1.0
if errorlevel 1 goto blad
:buduj
echo.
echo Kompiluje i podpisuje aplikacje...
call cordova build android --release --buildConfig=build.json
if errorlevel 1 goto blad
copy /y "platforms\android\app\build\outputs\apk\release\app-release.apk" "RadMat-GPW.apk" >nul
if errorlevel 1 goto blad
echo.
echo GOTOWE: %~dp0RadMat-GPW.apk
echo Przenies ten plik na telefon i otworz go, zeby zainstalowac.
if not defined CI pause
exit /b 0
:brakcordovy
echo.
echo Nie znaleziono Cordovy. Zainstaluj ja poleceniem:  npm install -g cordova
if not defined CI pause
exit /b 1
:blad
echo.
echo BLAD budowania - przeczytaj komunikat powyzej.
echo Najczestsze przyczyny: brak Android SDK Platform 36 albo Build-Tools 36
echo (Android Studio - SDK Manager), zle ustawione JAVA_HOME lub ANDROID_HOME.
if not defined CI pause
exit /b 1
