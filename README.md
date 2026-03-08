# TITIKMU AI Chatbot

A full-stack AI chatbot application built with Next.js (frontend), Express (backend), and Google Gemini API for intelligent conversations.

## Features

✨ **Core Features:**
- 🤖 AI-powered conversations using Google Gemini
- 💬 Real-time chat with message history
- 📁 File upload and attachment support
- 🎤 Voice input recognition (Web Speech API)
- 📱 Responsive design for mobile and desktop
- 🗂️ Conversation history management
- 🎨 Dark theme UI

## Project Structure

```
TITIKMU-AI/
├── frontend/              # Next.js frontend application
│   ├── app/              # Next.js app directory
│   ├── components/       # React components
│   ├── lib/              # Utility functions and hooks
│   ├── styles/           # CSS/Tailwind styles
│   └── package.json
├── backend/               # Express.js backend API
│   ├── server.js         # Main server file
│   ├── package.json
│   └── uploads/          # File upload directory
└── README.md
```

## Prerequisites

- Node.js (v16 or higher)
- npm or yarn
- Google Gemini API key (get it from [Google AI Studio](https://makersuite.google.com/app/apikey))

## Installation & Setup

### 1. Clone the repository and navigate to the project:

```bash
cd "c:\Users\User\OneDrive\ドキュメント\TITIKMU-AI"
```

### 2. Backend Setup

```bash
cd backend
npm install
```

Create a `.env` file in the backend directory:
```bash
cp .env.example .env
```

Edit `.env` and add your Google API key:
```
PORT=5000
NODE_ENV=development
GOOGLE_API_KEY=your_google_api_key_here
FRONTEND_URL=http://localhost:3000
```

Start the backend server:
```bash
npm run dev
```

The backend will run on `http://localhost:5000`

### 3. Frontend Setup

```bash
cd frontend
npm install
```

Create a `.env.local` file in the frontend directory:
```bash
cp .env.local.example .env.local
```

Edit `.env.local`:
```
NEXT_PUBLIC_API_URL=http://localhost:5000
```

Start the frontend development server:
```bash
npm run dev
```

The frontend will run on `http://localhost:3000`

## API Endpoints

### Conversations
- `POST /api/conversations` - Create a new conversation
- `GET /api/conversations` - Get all conversations
- `GET /api/conversations/:conversationId` - Get a specific conversation
- `DELETE /api/conversations/:conversationId` - Delete a conversation

### Chat
- `POST /api/chat` - Send a message and get AI response

### Files
- `POST /api/upload` - Upload files

## Usage

1. Open your browser and navigate to `http://localhost:3000`
2. Start a new conversation by clicking "New Chat"
3. Type your message in the input box
4. (Optional) Click the file icon to upload attachments
5. (Optional) Click the mic icon to use voice input
6. Press Enter or click Send to submit your message
7. The AI will respond with relevant information

## Browser Support

- Chrome/Chromium (recommended)
- Firefox
- Safari
- Edge
- Voice input requires Chrome or Edge (Web Speech API)

## Technologies Used

### Frontend
- **Next.js 14** - React framework
- **Tailwind CSS** - Styling
- **Axios** - HTTP client
- **React Markdown** - Markdown rendering
- **React Hot Toast** - Notifications
- **Web Speech API** - Voice input

### Backend
- **Express.js** - Web framework
- **Google Generative AI SDK** - AI API
- **Multer** - File uploads
- **CORS** - Cross-origin support
- **UUID** - Unique ID generation

## Environment Variables

### Backend (.env)
- `PORT` - Server port (default: 5000)
- `NODE_ENV` - Environment (development/production)
- `GOOGLE_API_KEY` - Google Gemini API key (required)
- `FRONTEND_URL` - Frontend URL for CORS

### Frontend (.env.local)
- `NEXT_PUBLIC_API_URL` - Backend API URL (default: http://localhost:5000)

## Getting Google Gemini API Key

1. Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Click "Create API Key"
3. Copy the API key and paste it in your `.env` file

## Troubleshooting

### "Cannot POST /api/chat"
- Make sure the backend server is running on port 5000
- Check that `NEXT_PUBLIC_API_URL` in frontend is set correctly

### API Key Error
- Verify your Google API key is valid
- Check that you've added it to the backend `.env` file
- Make sure there are no extra spaces in the `.env` file

### Voice Input Not Working
- Voice input only works in Chrome, Edge, or Safari
- Make sure your browser has microphone permissions
- Check browser console for errors

## Performance Optimization

- Message history is stored in memory (for production, use a database)
- Consider implementing pagination for large conversation histories
- Add caching for repeated queries

## Security Considerations

- Never commit `.env` files to version control
- Use environment variables for sensitive data
- Implement authentication for production
- Validate and sanitize file uploads
- Add rate limiting to API endpoints

## Future Enhancements

- 🗄️ Database integration (MongoDB/PostgreSQL)
- 🔐 User authentication & authorization
- 🎨 Customizable themes
- 📊 Analytics dashboard
- 🔄 Conversation export/import
- 🌍 Multi-language support
- 📲 Mobile app (React Native)
- 🎯 Prompt templates

## License

This project is licensed under the ISC License.

## Support

For issues or questions, please check:
1. The browser console for error messages
2. Backend server logs
3. API response errors

## Contributing

Contributions are welcome! Feel free to fork, submit issues, or create pull requests.

---

**Made with ❤️ for TITIKMU**
