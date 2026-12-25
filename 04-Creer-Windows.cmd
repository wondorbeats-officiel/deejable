@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>&1
if errorlevel 1 goto :node
node -e "process.exit(Number(process.versions.node.split('.')[0]) >= 24 ? 0 : 1)"
if errorlevel 1 goto :node
echo Preparation de la version Windows x64. Une connexion est necessaire.
call npm.cmd ci --ignore-scripts --no-fund --no-audit
if errorlevel 1 goto :erreur
node scripts\windows.cjs
if errorlevel 1 goto :erreur
echo.
echo Termine.
pause
exit /b 0
:node
echo Installe Node.js 24 ou plus recent depuis https://nodejs.org/fr/
echo Rouvre ensuite ce fichier.
pause
exit /b 1
:erreur
echo.
echo Une erreur est survenue. Garde le message affiche ci-dessus.
pause
exit /b 1
