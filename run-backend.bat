@echo off
REM Скрипт для запуска Backend
REM Просто запусти этот файл дважды кликом

echo ========================================
echo  Car AI - Backend (Flask)
echo ========================================
echo.

cd /d "%~dp0backend"

if not exist "app.py" (
    echo ОШИБКА: app.py не найден!
    pause
    exit /b 1
)

echo Запуск Flask...
echo.
echo Открой браузер: http://localhost:5173
echo.

python -m flask --app app run

pause
