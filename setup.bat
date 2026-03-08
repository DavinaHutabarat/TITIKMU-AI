@echo off
REM TITIKMU Chatbot Startup Script for Windows

echo.
echo 🚀 TITIKMU AI Chatbot - Starting...
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

echo ✅ Node.js version:
node --version
echo.

REM Create backend .env if not exists
echo 📝 Setting up backend...
if not exist "backend\.env" (
    echo Creating backend\.env file...
    copy backend\.env.example backend\.env
    echo ⚠️  Please edit backend\.env and add your Google API key!
)

REM Install backend dependencies
cd backend
if not exist "node_modules" (
    echo 📦 Installing backend dependencies...
    call npm install
)
echo ✅ Backend ready!
cd ..

REM Create frontend .env if not exists
echo.
echo 📝 Setting up frontend...
if not exist "frontend\.env.local" (
    echo Creating frontend\.env.local file...
    copy frontend\.env.local.example frontend\.env.local
)

REM Install frontend dependencies
cd frontend
if not exist "node_modules" (
    echo 📦 Installing frontend dependencies...
    call npm install
)
echo ✅ Frontend ready!
cd ..

echo.
echo ===============================================================
echo 🎉 Setup Complete!
echo ===============================================================
echo.
echo 📌 Next Steps:
echo.
echo 1️⃣  Add your Google Gemini API key to: backend\.env
echo    Get it from: https://makersuite.google.com/app/apikey
echo.
echo 2️⃣  Start the backend (Terminal 1):
echo    cd backend ^&^& npm run dev
echo.
echo 3️⃣  Start the frontend (Terminal 2):
echo    cd frontend ^&^& npm run dev
echo.
echo 4️⃣  Open http://localhost:3000 in your browser
echo.
echo ===============================================================
echo.
pause
