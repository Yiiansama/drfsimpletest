@echo off
setlocal enabledelayedexpansion

pip install -r requirements.txt
if errorlevel 1 (
    echo Error al instalar dependencias
    exit /b 1
)

python manage.py collectstatic --no-input
if errorlevel 1 (
    echo Error al ejecutar collectstatic
    exit /b 1
)

python manage.py migrate
if errorlevel 1 (
    echo Error al ejecutar migrate
    exit /b 1
)


