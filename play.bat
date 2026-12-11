@echo off
title VOXELREALM // RAYSCALE EDITION
cd /d "%~dp0"

echo Starting VOXELREALM: RAYSCALE local app server on http://localhost:8090 ...
start "VOXELREALM Server" /MIN powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"

timeout /t 1 /nobreak >nul

set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"

if exist "%EDGE%" (
  start "" "%EDGE%" --app=http://localhost:8090/index.html --window-size=1440,900
) else if exist "%CHROME%" (
  start "" "%CHROME%" --app=http://localhost:8090/index.html --window-size=1440,900
) else (
  start "" http://localhost:8090/index.html
)
