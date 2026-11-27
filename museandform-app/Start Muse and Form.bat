@echo off
setlocal
cd /d "%~dp0"
set "NODE_EXE="
if exist "%USERPROFILE%\Downloads\node-v26.13.1-win-x64\node.exe" set "NODE_EXE=%USERPROFILE%\Downloads\node-v26.13.1-win-x64\node.exe"
if not defined NODE_EXE for /f "delims=" %%N in ('where node 2^>nul') do if not defined NODE_EXE set "NODE_EXE=%%N"
if not defined NODE_EXE if exist "%USERPROFILE%\Downloads\node-v26.13.1-win-x64.zip" (
  echo Preparing the portable Node.js runtime...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%USERPROFILE%\Downloads\node-v26.13.1-win-x64.zip' -DestinationPath '%TEMP%\MuseFormNode' -Force"
  if exist "%TEMP%\MuseFormNode\node-v26.13.1-win-x64\node.exe" set "NODE_EXE=%TEMP%\MuseFormNode\node-v26.13.1-win-x64\node.exe"
)
if not defined NODE_EXE (
  echo Node.js is missing. Install Node.js or save the official ZIP as node-v26.13.1-win-x64.zip in Downloads.
  pause
  exit /b 1
)
start "Muse & Form server" /min "%NODE_EXE%" "%~dp0server.js"
timeout /t 3 /nobreak >nul
start "" "http://localhost:8000"


