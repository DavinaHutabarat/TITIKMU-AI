require('dotenv').config();
const express = require('express');
const cors = require('cors');
const { v4: uuidv4 } = require('uuid');
const { GoogleGenerativeAI } = require('@google/generative-ai');

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// Inisialisasi Google AI
const genAI = new GoogleGenerativeAI(process.env.GOOGLE_API_KEY);
const conversationHistory = new Map();

// Endpoint untuk membuat chat baru
app.post('/api/conversations', (req, res) => {
  const conversationId = uuidv4();
  conversationHistory.set(conversationId, { id: conversationId, messages: [] });
  res.json({ success: true, conversationId });
});

// Endpoint untuk mengirim pesan
app.post('/api/chat', async (req, res) => {
  try {
    const { conversationId, message } = req.body;
    if (!conversationHistory.has(conversationId)) {
      return res.status(404).json({ success: false, error: 'Sesi tidak ditemukan' });
    }

    const conversation = conversationHistory.get(conversationId);
    
    // Panggil model secara langsung (Hardcoded untuk menghindari error 404)
    const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });

    const result = await model.generateContent(message);
    const aiResponse = result.response.text();

    const assistantMessage = { role: 'assistant', content: aiResponse };
    conversation.messages.push({ role: 'user', content: message }, assistantMessage);

    res.json({ success: true, assistantMessage });
  } catch (error) {
    console.error(error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// Jalankan di port 5005
const PORT = 5005;
app.listen(PORT, () => {
  console.log(`TITIKMU Backend aktif di port ${PORT}`);
});