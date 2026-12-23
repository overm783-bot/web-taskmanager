@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"
node -e "process.exit(parseInt(process.versions.node) >= 24 ? 0 : 1)" 2>nul
if errorlevel 1 (
  echo Установите Node.js 24 или новее с https://nodejs.org/en/download и запустите файл снова.
  pause
  exit /b 1
)
node TaskList/server.mjs --open
if errorlevel 1 pause
