@echo off
cd /d "%~dp0"
echo Descargando precios, JSON e imagenes actualizados desde GitHub...
git pull --rebase --autostash origin main
if errorlevel 1 (
    echo.
    echo Hubo un problema o conflicto al traer los cambios desde GitHub.
    if not "%~1"=="--silent" pause
    exit /b 1
)
echo.
echo === PC LOCAL ACTUALIZADA ===
if not "%~1"=="--silent" pause
