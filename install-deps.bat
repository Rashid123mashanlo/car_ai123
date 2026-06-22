@echo off
REM Скрипт для установки зависимостей
REM Просто запусти этот файл дважды кликом

echo ========================================
echo  Car AI - Установка зависимостей
echo ========================================
echo.

REM Переход в папку backend
cd /d "%~dp0backend"

if not exist "requirements.txt" (
    echo ОШИБКА: requirements.txt не найден!
    echo Убедись что скрипт в папке: car ai\car ai\
    pause
    exit /b 1
)

echo Установка Python зависимостей...
echo.

python -m pip install --upgrade pip

echo.
echo Установка из requirements.txt...
python -m pip install -r requirements.txt

echo.
echo Установка OpenAI (если не был установлен)...
python -m pip install openai

echo.
echo ========================================
echo  Готово! Все зависимости установлены.
echo ========================================
echo.
pause
