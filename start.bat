@echo off
REM Универсальный скрипт запуска для Windows

title AI Car Chat - Starter

cls
echo.
echo  ====================================
echo      AI Car Chat - Starter
echo  ====================================
echo.
echo  1. Backend (Flask - порт 5000)
echo  2. Frontend (Vite - порт 5173)
echo.
set /p choice="Выбери номер (1 или 2): "

if "%choice%"=="1" (
    cd backend
    pip install -r requirements.txt >nul 2>&1
    echo.
    echo Запуск Backend...
    python -m flask --app app run
) else if "%choice%"=="2" (
    cd frontend
    call npm install >nul 2>&1
    echo.
    echo Запуск Frontend...
    call npm run dev
) else (
    echo Неверный выбор!
    pause
)
