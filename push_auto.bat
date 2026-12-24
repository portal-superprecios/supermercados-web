@echo off
setlocal
cd /d "%~dp0"

:loop
echo [%date% %time%] Iniciando actualizacion automatica...

echo [1/5] Trayendo ultimos cambios de GitHub...
git pull --rebase --autostash origin main

echo [2/5] Ejecutando scraper unificado (JSON + WebP)...
python scraper.py

echo [3/5] Agregando archivos a Git...
git add .

echo [4/5] Creando commit...
git commit -m "Actualizacion automatica: %date% %current_time%"

echo [5/5] Subiendo a GitHub...
git push origin main

echo.
echo [%date% %time%] === ACTUALIZACION COMPLETADA ===
echo Esperando 12 horas para la proxima actualizacion (puedes cerrar esta ventana)...
echo.

timeout /t 43200 /nobreak

goto loop
