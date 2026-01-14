# Project Structure

```
Assignment_Dataanalystintern/
│
├── backend/                    # FastAPI backend
│   ├── __init__.py
│   ├── main.py                # FastAPI application entry point
│   ├── config.py              # Configuration and settings
│   ├── database.py            # Database models and setup
│   │
│   ├── agents/                # LangChain agents
│   │   ├── __init__.py
│   │   ├── base_agent.py      # Base agent class
│   │   ├── summary_agent.py   # Meeting summary generation
│   │   ├── action_item_agent.py  # Action item extraction
│   │   ├── risk_detection_agent.py  # Risk/conflict detection
│   │   ├── fact_check_agent.py     # Fact validation
│   │   └── memory_agent.py         # Memory management
│   │
│   ├── services/              # Business logic services
│   │   ├── __init__.py
│   │   ├── audio_processor.py    # Audio transcription
│   │   ├── streaming_rag.py      # Vector DB and RAG
│   │   ├── security.py           # PII masking
│   │   └── automation.py         # Task/email automation
│   │
│   └── routers/               # API routes
│       ├── __init__.py
│       ├── meetings.py        # Meeting management endpoints
│       ├── shadow_chat.py     # Shadow chat endpoints
│       ├── memory.py          # Memory search endpoints
│       └── automation.py      # Automation endpoints
│
├── frontend/                  # React frontend
│   ├── public/
│   │   └── index.html
│   │
│   └── src/
│       ├── index.js           # React entry point
│       ├── index.css
│       ├── App.js             # Main app component
│       │
│       ├── components/        # React components
│       │   ├── Dashboard.js   # Main dashboard
│       │   └── MeetingView.js # Meeting detail view
│       │
│       └── services/
│           └── api.js         # API client functions
│
├── sample_data/               # Test data
│   └── sample_meeting.txt     # Sample meeting transcript
│
├── requirements.txt           # Python dependencies
├── package.json               # Node.js dependencies
├── .gitignore
├── README.md                  # Main documentation
├── SETUP_INSTRUCTIONS.md      # Setup guide
├── ARCHITECTURE.md            # Architecture overview
├── PROJECT_STRUCTURE.md       # This file
│
├── setup.py                   # Setup script
├── start_backend.sh           # Backend start script (Unix)
└── start_backend.bat          # Backend start script (Windows)
```

## Key Files Explained

### Backend

- **main.py**: FastAPI app initialization, middleware setup, router registration
- **config.py**: Environment-based configuration using Pydantic
- **database.py**: SQLAlchemy models (Meeting, ActionItem, ShadowChat, Memory)
- **agents/**: Specialized LangChain agents for different tasks
- **services/**: Core business logic separated from API layer
- **routers/**: RESTful API endpoints organized by domain

### Frontend

- **App.js**: Main React app with routing
- **Dashboard.js**: Meeting list and navigation
- **MeetingView.js**: Comprehensive meeting interface with tabs
- **api.js**: Centralized API client with all endpoint functions

### Configuration

- **requirements.txt**: Python packages with versions
- **package.json**: React dependencies and scripts
- **.env**: Environment variables (API keys, database URLs)

## Data Storage

- **meetings.db**: SQLite database (created automatically)
- **chroma_db/**: ChromaDB vector database directory (created automatically)

## Running the Application

1. Backend: `uvicorn backend.main:app --reload`
2. Frontend: `cd frontend && npm start`

## Development Workflow

1. Backend changes: Restart uvicorn server
2. Frontend changes: Hot reload via React Scripts
3. Database changes: Modify models in `database.py`, restart backend
4. Agent changes: Modify agent files in `backend/agents/`
