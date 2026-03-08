#!/bin/bash
# TITIKMU Chatbot Startup Script

echo "🚀 TITIKMU AI Chatbot - Starting..."
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

echo "✅ Node.js version: $(node --version)"
echo ""

# Create backend .env if not exists
echo "📝 Setting up backend..."
if [ ! -f backend/.env ]; then
    echo "Creating backend/.env file..."
    cp backend/.env.example backend/.env
    echo "⚠️  Please edit backend/.env and add your Google API key!"
fi

# Install backend dependencies
cd backend
if [ ! -d "node_modules" ]; then
    echo "📦 Installing backend dependencies..."
    npm install
fi
echo "✅ Backend ready!"
cd ..

# Create frontend .env if not exists
echo ""
echo "📝 Setting up frontend..."
if [ ! -f frontend/.env.local ]; then
    echo "Creating frontend/.env.local file..."
    cp frontend/.env.local.example frontend/.env.local
fi

# Install frontend dependencies
cd frontend
if [ ! -d "node_modules" ]; then
    echo "📦 Installing frontend dependencies..."
    npm install
fi
echo "✅ Frontend ready!"
cd ..

echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "🎉 Setup Complete!"
echo "═══════════════════════════════════════════════════════════════"
echo ""
echo "📌 Next Steps:"
echo ""
echo "1️⃣  Add your Google Gemini API key to: backend/.env"
echo "   Get it from: https://makersuite.google.com/app/apikey"
echo ""
echo "2️⃣  Start the backend (Terminal 1):"
echo "   cd backend && npm run dev"
echo ""
echo "3️⃣  Start the frontend (Terminal 2):"
echo "   cd frontend && npm run dev"
echo ""
echo "4️⃣  Open http://localhost:3000 in your browser"
echo ""
echo "═══════════════════════════════════════════════════════════════"
