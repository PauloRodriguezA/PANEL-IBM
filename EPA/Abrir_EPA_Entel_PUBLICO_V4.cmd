@echo off
title EPA Entel Publico V8 Estable
cd /d "%~dp0"
set "EPA_DIR=%CD%"
echo ==============================================
echo  EPA Entel - modo publico V8 estable
echo ==============================================
echo.
if not exist "%~dp0..\publicar_epa_resiliente.ps1" (
    echo ERROR: No encuentro publicar_epa_resiliente.ps1
    echo Debe estar en la carpeta raiz del panel.
    echo.
    pause
    exit /b 1
)
if not exist "EPA.PY" (
    echo ERROR: No encuentro EPA.PY en esta carpeta.
    echo Copia este CMD y el PS1 en la carpeta donde esta EPA.PY.
    echo.
    pause
    exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -NoExit -File "%~dp0..\publicar_epa_resiliente.ps1" -Provider "IBM" -Port 8080 -EpaDir "%EPA_DIR%" -DbName "epa_entel.sqlite3" -CatalogName "IBM_2026.xlsx"
pause
