@echo off
setlocal
cd /d "%~dp0"
title Building Geyser with offhand
set "LOG=%~dp0build-log.txt"

echo This builds Geyser from the geyser-src folder next to this file.
echo It downloads Gradle and Minecraft build files, and changes nothing outside this
echo folder except the normal Gradle cache in your user folder (.gradle).
echo.

set "JAVA_HOME="
for /d %%D in ("%ProgramFiles%\Java\jdk-25*") do set "JAVA_HOME=%%~fD"
if not defined JAVA_HOME (
  echo Java 25 JDK was not found in "%ProgramFiles%\Java".
  goto failed
)
echo Using Java: %JAVA_HOME%
echo The first build can take a while. Progress is saved in build-log.txt.
echo.

cd geyser-src
call gradlew.bat :fabric:build -x test --no-daemon --console=plain > "%LOG%" 2>&1
if errorlevel 1 goto failed
cd ..

if not exist output mkdir output
copy /y "geyser-src\bootstrap\mod\fabric\build\libs\Geyser-Fabric.jar" output >nul
if errorlevel 1 goto failed
echo Done. The finished file is in the output folder.
pause
exit /b 0

:failed
echo.
echo The build did not finish. Send build-log.txt to Claude in the chat.
pause
exit /b 1
