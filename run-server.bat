@echo off
setlocal

set "PROJECT_ROOT=%~dp0"
set "RUN_DIR=%PROJECT_ROOT%run"
set "SERVER_JAR=%RUN_DIR%\lsfusion-server-6.1.jar"

if not exist "%RUN_DIR%" mkdir "%RUN_DIR%"

copy /Y "%PROJECT_ROOT%src\main\lsfusion\StudentTesting.lsf" "%RUN_DIR%\StudentTesting.lsf" >nul
copy /Y "%PROJECT_ROOT%src\main\resources\lsfusion.properties" "%RUN_DIR%\lsfusion.properties" >nul

if not exist "%SERVER_JAR%" (
  echo Downloading lsFusion server...
  powershell -NoProfile -Command "Invoke-WebRequest -UseBasicParsing -Uri 'https://download.lsfusion.org/java/lsfusion-server-6.1.jar' -OutFile '%SERVER_JAR%'"
)

echo Starting lsFusion server...
echo If DB auth fails, edit: src\main\resources\lsfusion.properties

pushd "%RUN_DIR%"
REM Important: -jar would ignore "." in classpath, and StudentTesting.lsf would not be found.
java -cp "%SERVER_JAR%;." -Dlsfusion.server.devmode=true -Dlsfusion.server.lightstart=true lsfusion.server.logics.BusinessLogicsBootstrap
popd

endlocal

