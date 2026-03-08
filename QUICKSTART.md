# Quick Start Guide - TITIKMU AI Chatbot

## ⚡ 5-Minute Quick Start

### Step 1: Get Google API Key (2 minutes)
1. Go to https://makersuite.google.com/app/apikey
2. Click "Create API Key"
3. Copy the key and save it

### Step 2: Setup Environment (1 minute)

**Windows:**
```bash
# Run setup script
setup.bat
```

**macOS/Linux:**
```bash
# Run setup script
bash setup.sh
```

### Step 3: Add API Key (1 minute)
1. Open `backend/.env`
2. Replace `your_google_api_key_here` with your actual key
3. Save the file

### Step 4: Start Development Servers (1 minute)

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```

### Step 5: Open in Browser
- Go to: http://localhost:3000
- Click "New Chat"
- Start typing!

---

## 📁 Project Structure Reference

```
backend/
├── server.js          # Main Express server
├── package.json       # Backend dependencies
└── .env              # Environment variables (create this)

frontend/
├── app/              # Next.js app directory
│   ├── page.tsx      # Main chat page
│   ├── layout.tsx    # Root layout
│   └── globals.css   # Global styles
├── components/       # React components
│   ├── ChatWindow.tsx
│   ├── ChatInput.tsx
│   └── Sidebar.tsx
├── lib/              # Utilities & hooks
│   ├── useChat.ts    # Chat logic hook
│   └── types.ts      # TypeScript types
└── package.json      # Frontend dependencies
```

---

## 🔧 Useful Commands

### Backend
```bash
cd backend

# Install dependencies
npm install

# Run development server (auto-restart)
npm run dev

# Run production server
npm start
```

### Frontend
```bash
cd frontend

# Install dependencies
npm install

# Run development server (hot reload)
npm run dev

# Build for production
npm run build

# Start production server
npm start

# Run linter
npm run lint
```

---

## ❓ FAQ & Troubleshooting

**Q: Error "Cannot find module"**
A: Run `npm install` in both frontend and backend folders

**Q: "API connection error"**
A: Make sure backend is running on port 5000 and frontend NEXT_PUBLIC_API_URL=http://localhost:5000

**Q: "Google API error"**
A: Verify your API key is valid at https://makersuite.google.com/app/apikey and is in backend/.env

**Q: Voice input not working**
A: Only works in Chrome/Edge. Check browser console for errors.

**Q: Port already in use**
A: Change PORT in backend/.env or kill the process using that port

---

## 🚀 Features Explained

### Chat History
- All conversations are saved in memory
- Click conversation in sidebar to load it
- Delete conversations with the X button

### File Upload
- Click file icon to upload attachments
- Supports any file type
- Multiple files at once

### Voice Input
- Click microphone icon to start recording
- Talk naturally
- Stop recording when done
- Works best with Chrome/Edge

### Message Formatting
- AI responses support Markdown
- Auto-detects code blocks
- Renders lists and links properly

---

## 🔐 Security Tips

- Never share your `.env` file
- Don't commit `.env` to Git
- Use strong API keys
- Keep dependencies updated: `npm update`

---

## 📊 Performance

- Messages stored in memory (resets on server restart)
- For production, add database
- Consider Redis for session management
- Add caching for repeated queries

---

## 🆘 Need Help?

1. Check browser console (F12) for frontend errors
2. Check terminal output for backend logs
3. Verify `.env` files have correct values
4. Make sure both servers are running
5. Clear browser cache and reload (Ctrl+Shift+R)

---

## 🎓 Next Learning Steps

- Add database (MongoDB/PostgreSQL)
- Implement user authentication
- Create custom system prompts
- Add more AI models
- Deploy to production

---

**Happy Chatting! 🎉**
