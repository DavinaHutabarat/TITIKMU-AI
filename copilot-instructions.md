# TITIKMU AI Chatbot Development Guide

## Project Overview
Full-stack AI chatbot application with:
- **Frontend**: Next.js 14 with React and Tailwind CSS
- **Backend**: Express.js with Google Gemini API
- **Features**: Chat history, file uploads, voice input, responsive UI

## Setup Instructions

### Backend Setup
1. Navigate to the backend folder: `cd backend`
2. Install dependencies: `npm install`
3. Create `.env` file with:
   ```
   PORT=5000
   NODE_ENV=development
   GOOGLE_API_KEY=your_api_key
   FRONTEND_URL=http://localhost:3000
   ```
4. Start server: `npm run dev` (runs on port 5000)

### Frontend Setup
1. Navigate to the frontend folder: `cd frontend`
2. Install dependencies: `npm install`
3. Create `.env.local` file with:
   ```
   NEXT_PUBLIC_API_URL=http://localhost:5000
   ```
4. Start dev server: `npm run dev` (runs on port 3000)

## Important Notes

### API Key
- Get Google Gemini API key from: https://makersuite.google.com/app/apikey
- Required for the app to work
- Add to backend `.env` file only

### File Structure
```
TITIKMU-AI/
├── backend/              # Express.js API
├── frontend/             # Next.js application
├── .gitignore           # Git ignore rules
└── README.md            # Full documentation
```

### Running Both Services

**Terminal 1 (Backend):**
```bash
cd backend
npm run dev
```

**Terminal 2 (Frontend):**
```bash
cd frontend
npm run dev
```

Then open http://localhost:3000

## Key Features
- ✅ AI-powered conversations (Google Gemini)
- ✅ Chat history management
- ✅ File upload support
- ✅ Voice input recognition
- ✅ Conversation persistence
- ✅ Dark theme UI
- ✅ Responsive design

## API Routes

**Conversation Management:**
- POST `/api/conversations` - Start new chat
- GET `/api/conversations` - List all chats
- GET `/api/conversations/:id` - Get specific chat
- DELETE `/api/conversations/:id` - Delete chat

**Messaging:**
- POST `/api/chat` - Send message and get AI response

**Files:**
- POST `/api/upload` - Upload files

## Troubleshooting

| Issue | Solution |
|-------|----------|
| API connection error | Check backend is running on port 5000 |
| Google API error | Verify API key is valid and added to .env |
| Voice not working | Use Chrome/Edge; check microphone permissions |
| Frontend connection refused | Ensure NEXT_PUBLIC_API_URL is correct |

## Development Tips
- Frontend runs in development mode with hot reload
- Backend uses nodemon for auto-restart
- Check browser console for frontend errors
- Check terminal output for backend logs
- All conversation data stored in memory (will reset on restart)

## Technology Stack
- **Frontend**: Next.js, React, TypeScript, Tailwind CSS
- **Backend**: Express, Node.js, Google Generative AI SDK
- **Communication**: REST API with JSON
- **Styling**: Tailwind CSS with dark theme
- **Voice**: Web Speech API

## Next Steps
1. Install dependencies for both frontend and backend
2. Add your Google Gemini API key to backend/.env
3. Start both servers
4. Open http://localhost:3000 in your browser
5. Begin chatting!

For full documentation, see README.md
