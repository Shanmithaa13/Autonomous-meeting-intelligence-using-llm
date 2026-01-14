# LLM-Driven Intelligent Meeting Assistant

A production-ready MVP of an intelligent meeting assistant that acts as a real-time AI teammate, not just a note-taker. Built with FastAPI, React, LangChain, and ChromaDB.

## Features

### Core Capabilities
- **Multimodal Input**: Audio (microphone/upload) and text (chat/screen text)
- **Real-time Processing**: Live transcription with streaming responses
- **StreamingRAG Memory**: Context-aware responses using vector database
- **Intelligent Agents**: Multiple specialized agents for different tasks
- **Shadow Chat**: Ask questions about the meeting in real-time
- **Post-Meeting Analysis**: Automatic summary, decisions, action items, and email drafts
- **Automation**: Task creation (Trello/Jira) and email sending (Gmail)
- **Security**: PII masking for emails, phone numbers, and sensitive data

### LLM-Driven Agents
1. **Summary Agent**: Generates meeting summaries
2. **Action Item Agent**: Extracts and tracks action items
3. **Risk/Conflict Detection Agent**: Detects disagreements and risks
4. **Fact-Check Agent**: Validates information against past meetings
5. **Memory Agent**: Manages long-term memory storage and retrieval

## Architecture

```
Frontend (React) ←→ Backend (FastAPI) ←→ Agents (LangChain/CrewAI)
                                      ←→ Vector DB (ChromaDB)
                                      ←→ Audio Processing (Whisper)
                                      ←→ External APIs (Mock)
```

## Prerequisites

- Python 3.10+
- Node.js 18+
- FFmpeg (for audio processing)
- OpenAI API key (or compatible LLM)

## Installation

### Backend Setup

1. Create a virtual environment:
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Install FFmpeg:
   - **Windows**: Download from https://ffmpeg.org/download.html and add to PATH
   - **macOS**: `brew install ffmpeg`
   - **Linux**: `sudo apt-get install ffmpeg`

4. Create `.env` file:
```bash
cp .env.example .env
```

Edit `.env` and add your API keys:
```
OPENAI_API_KEY=your_openai_api_key_here
ASSEMBLYAI_API_KEY=your_assemblyai_key_here  # Optional, for better transcription
DATABASE_URL=sqlite:///./meetings.db
CHROMA_PERSIST_DIR=./chroma_db
```

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

## Running the Application

### Start Backend

```bash
# From project root
uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000
```

### Start Frontend

```bash
# From frontend directory
npm start
```

The application will be available at:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Docs: http://localhost:8000/docs

## Usage

### Starting a Meeting

1. Click "Start New Meeting" on the dashboard
2. Choose input method:
   - **Microphone**: Real-time audio capture
   - **Upload Audio**: Upload a recorded meeting file (WAV, MP3, M4A)
   - **Text Input**: Type or paste meeting transcript
3. Enable "Shadow Chat" to ask questions during the meeting

### During Meeting

- **Live Transcript**: See real-time transcription
- **Shadow Chat**: Ask the AI questions about what's happening
- **Insights**: View real-time insights, decisions, and action items

### After Meeting

Automatically generated:
- **Meeting Summary**
- **Decisions Made**
- **Action Items** (with assignments)
- **Follow-up Email Draft**

Actions available:
- **Create Tasks**: Send action items to Trello/Jira (mock)
- **Send Email**: Send follow-up email via Gmail (mock)
- **Save to Memory**: Store meeting in long-term memory

## Project Structure

```
.
├── backend/
│   ├── main.py                 # FastAPI application
│   ├── config.py               # Configuration
│   ├── models/                 # Database models
│   ├── agents/                 # LangChain agents
│   │   ├── summary_agent.py
│   │   ├── action_item_agent.py
│   │   ├── risk_detection_agent.py
│   │   ├── fact_check_agent.py
│   │   └── memory_agent.py
│   ├── services/               # Business logic
│   │   ├── audio_processor.py
│   │   ├── streaming_rag.py
│   │   ├── security.py
│   │   └── automation.py
│   ├── routers/                # API routes
│   └── database.py             # Database setup
├── frontend/
│   ├── src/
│   │   ├── components/         # React components
│   │   ├── services/           # API clients
│   │   └── App.js
│   └── public/
├── tests/                      # Test files
├── sample_data/                # Sample meeting audio/transcripts
└── README.md
```

## API Endpoints

### Meeting Management
- `POST /api/meetings/start` - Start a new meeting
- `POST /api/meetings/{meeting_id}/audio` - Upload audio chunk
- `GET /api/meetings/{meeting_id}/transcript` - Get live transcript
- `POST /api/meetings/{meeting_id}/end` - End meeting and process
- `GET /api/meetings/{meeting_id}/summary` - Get meeting summary
- `GET /api/meetings/{meeting_id}/action-items` - Get action items

### Shadow Chat
- `POST /api/meetings/{meeting_id}/chat` - Send shadow chat message
- `GET /api/meetings/{meeting_id}/chat/history` - Get chat history

### Memory & Search
- `GET /api/memory/search` - Search past meetings
- `POST /api/memory/store` - Store meeting in memory

### Automation
- `POST /api/automation/create-tasks` - Create tasks in Trello/Jira
- `POST /api/automation/send-email` - Send follow-up email

## Testing

### Sample Data

Use the provided sample meeting transcript in `sample_data/sample_meeting.txt` for testing.

### Test Meeting Flow

1. Start a meeting
2. Upload sample audio or paste sample transcript
3. Use shadow chat to ask questions
4. End meeting and review generated summary
5. Test automation features

## Security

- All PII (emails, phone numbers) is automatically masked before storage
- Uses Presidio for PII detection and anonymization
- Configurable security policies in `backend/services/security.py`

## Development

### Adding New Agents

1. Create agent file in `backend/agents/`
2. Inherit from base agent class
3. Register in `backend/main.py`

### Customizing LLM

Edit `backend/config.py` to change LLM provider or model.

## Troubleshooting

### Audio Processing Issues
- Ensure FFmpeg is installed and in PATH
- Check audio file format is supported (WAV, MP3, M4A)
- Verify microphone permissions

### Vector Database Issues
- Ensure `CHROMA_PERSIST_DIR` exists and is writable
- Clear `chroma_db` folder if corruption occurs

### API Key Issues
- Verify `.env` file exists and contains valid keys
- Check API key permissions and quotas

## License

MIT

## Contributing

This is an MVP. Contributions welcome!
