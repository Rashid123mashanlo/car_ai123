@echo off
REM Скрипт для запуска Frontend
REM Просто запусти этот файл дважды кликом

echo ========================================
echo  Car AI - Frontend (Vite)
echo ========================================
echo.

cd /d "%~dp0frontend"

if not exist "package.json" (
    echo ОШИБКА: package.json не найден!
    pause
    exit /b 1
)

echo Установка зависимостей (если нужно)...
call npm install

echo.
echo Запуск Vite dev сервера...
echo.

call npm run dev

pause
