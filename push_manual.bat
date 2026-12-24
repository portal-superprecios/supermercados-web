@echo off
setlocal
cd /d "%~dp0"

set current_date=%date%
set current_time=%time%

echo [1/5] Trayendo ultimos cambios de GitHub...
git pull --rebase --autostash origin main

echo [2/5] Reconstruyendo base JSON de la web...
python scraper.py --rebuild-only

echo [3/5] Agregando archivos a Git...
git add .

echo [4/5] Creando commit...
git commit -m "Actualizacion manual de datos: %current_date% %current_time%"

echo [5/5] Subiendo a GitHub...
git push origin main

echo.
echo === PROCESO COMPLETADO ===
pause
