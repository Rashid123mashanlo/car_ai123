# 🚗 AI Car Chat

Простое приложение для консультации про машины.

## 🚀 Быстрый старт

### Windows:
```
start.bat
```

### Mac/Linux:
```
bash start.sh
```

### Или вручную:

**Backend (Terminal 1):**
```bash
cd backend
pip install -r requirements.txt
flask --app app run
```

**Frontend (Terminal 2):**
```bash
cd frontend
npm install
npm run dev
```

Откроется: **http://localhost:5173**

---

## 📁 Структура

```
backend/          # Flask API
├── app.py        # Главное приложение
├── routes/       # API endpoints
│   ├── chat.py   # 💬 Чат про машины
│   ├── predict.py # 📊 Анализ цены
│   └── history.py # 📜 История
└── requirements.txt

frontend/         # React + Vite
├── src/
│   ├── App.jsx
│   └── presentation/
│       └── pages/
│           ├── HomePage.jsx     # 💬 Чат
│           └── HistoryPage.jsx  # 📜 История
└── package.json
```

---

## ✨ Возможности

- 💬 **Чат** - спроси про цену, надежность, расход топлива
- 📊 **Анализ** - предсказание цены по параметрам авто
- 📜 **История** - все запросы сохраняются в БД

---

**Готово! Начни с `start.bat` или запусти вручную** 🎉



