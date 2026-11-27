@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>&1
if errorlevel 1 (
 echo Node.js introuvable. Installez Node.js.
 pause
 exit /b 1
)
set "PORT=0"
set "SQUEERAL_OPEN=1"
node "%~dp0server.js"
echo Le serveur est arrete.
pause
