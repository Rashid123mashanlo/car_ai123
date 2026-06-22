#!/bin/bash
# Универсальный скрипт запуска (для Mac/Linux)

echo "🚗 AI Car Chat"
echo "==============="
echo ""
echo "Выбери что запустить:"
echo "1) Backend (Flask - порт 5000)"
echo "2) Frontend (Vite - порт 5173)"
echo "3) Оба (нужны 2 терминала)"
echo ""
read -p "Введи номер (1/2/3): " choice

case $choice in
  1)
    cd backend
    pip install -r requirements.txt 2>/dev/null
    flask --app app run
    ;;
  2)
    cd frontend
    npm install 2>/dev/null
    npm run dev
    ;;
  3)
    echo "Откроем оба сервера..."
    cd backend
    pip install -r requirements.txt 2>/dev/null
    echo "Backend запускается..."
    flask --app app run &
    cd ../frontend
    npm install 2>/dev/null
    echo "Frontend запускается..."
    npm run dev
    ;;
  *)
    echo "Неверный выбор"
    exit 1
    ;;
esac
