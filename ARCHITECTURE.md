# Architecture Overview

## System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     React Frontend                          │
│  - Dashboard                                                │
│  - Meeting View (Live Transcript, Summary, Action Items)    │
│  - Shadow Chat                                              │
└───────────────────┬─────────────────────────────────────────┘
                    │ HTTP/REST API
┌───────────────────▼─────────────────────────────────────────┐
│                  FastAPI Backend                            │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │   Routers    │  │   Services   │  │    Agents    │     │
│  │              │  │              │  │              │     │
│  │ - meetings   │  │ - audio      │  │ - summary    │     │
│  │ - shadow_chat│  │ - streaming  │  │ - action_item│     │
│  │ - memory     │  │   _rag       │  │ - risk       │     │
│  │ - automation │  │ - security   │  │ - fact_check │     │
│  │              │  │ - automation │  │ - memory     │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
└───────────────────┬─────────────────────────────────────────┘
                    │
        ┌───────────┴───────────┐
        │                       │
┌───────▼────────┐    ┌─────────▼─────────┐
│   SQLite DB    │    │   ChromaDB        │
│                │    │   (Vector Store)  │
│ - meetings     │    │                   │
│ - action_items │    │ - meeting_memory  │
│ - shadow_chat  │    │ - embeddings      │
│ - memory       │    │                   │
└────────────────┘    └───────────────────┘
```

## Data Flow

### 1. Meeting Start
```
User → Frontend → POST /api/meetings/start → Backend → SQLite
```

### 2. Audio/Transcript Input
```
User uploads audio → Backend → Whisper/AssemblyAI → Transcript → SQLite
User types transcript → Backend → SQLite
```

### 3. Real-time Processing
```
Transcript → StreamingRAG (retrieve context) → Agents → Results → Frontend
```

### 4. Shadow Chat
```
User question → StreamingRAG (search past meetings) → LLM → Response → Frontend
```

### 5. Post-Meeting Processing
```
End Meeting → All Agents Run:
  - Summary Agent → Generate summary
  - Action Item Agent → Extract action items
  - Risk Detection Agent → Identify conflicts/risks
  - Fact-Check Agent → Validate against past meetings
  - Memory Agent → Store in ChromaDB
```

## Components

### Backend Services

#### Audio Processor
- Handles audio file uploads
- Transcribes using Whisper or AssemblyAI
- Supports multiple audio formats

#### StreamingRAG
- Stores meeting transcripts in ChromaDB
- Retrieves relevant context during meetings
- Builds knowledge graphs

#### Security Service
- Detects and masks PII (emails, phone numbers)
- Uses Presidio for entity recognition
- Sanitizes data before storage

#### Automation Service
- Creates tasks in Trello/Jira (mock)
- Sends emails via Gmail (mock)
- Formats action items for automation

### Agents (LangChain)

#### Summary Agent
- Generates concise meeting summaries
- Considers past meeting context
- Highlights key decisions and outcomes

#### Action Item Agent
- Extracts action items from transcript
- Identifies assignees and due dates
- Structures output as JSON

#### Risk Detection Agent
- Detects disagreements and conflicts
- Identifies potential risks
- Categorizes by severity

#### Fact-Check Agent
- Validates claims against past meetings
- Identifies contradictions
- Provides evidence-based analysis

#### Memory Agent
- Stores meetings in vector database
- Builds knowledge graphs
- Manages long-term memory retrieval

### Frontend Components

#### Dashboard
- List of past meetings
- Start new meeting button
- Feature overview

#### Meeting View
- **Transcript Tab**: Live transcript with manual input
- **Summary Tab**: AI-generated summary
- **Action Items Tab**: Extracted action items with assignments
- **Risks Tab**: Detected risks and conflicts
- **Shadow Chat Tab**: Real-time Q&A about the meeting

## Database Schema

### Meetings Table
- id, title, transcript, summary
- decisions (JSON), action_items (JSON), risks (JSON)
- participants (JSON)
- meeting_date, created_at, updated_at
- status (active, ended, processed)

### Action Items Table
- id, meeting_id, description
- assignee, due_date, status
- external_id (for Trello/Jira)

### Shadow Chat Table
- id, meeting_id
- user_message, ai_response
- created_at

### Memory Table
- id, meeting_id, content
- metadata (JSON), created_at

## Vector Database (ChromaDB)

### Collection: meeting_memory
- Documents: Meeting chunks (transcript + summary)
- Metadata: meeting_id, chunk_index, timestamp
- Used for semantic search and context retrieval

## API Endpoints

### Meetings
- `POST /api/meetings/start` - Start new meeting
- `POST /api/meetings/{id}/audio` - Upload audio
- `POST /api/meetings/{id}/transcript` - Add transcript
- `GET /api/meetings/{id}/transcript` - Get transcript
- `POST /api/meetings/{id}/end` - End and process meeting
- `GET /api/meetings/{id}/summary` - Get summary
- `GET /api/meetings/{id}/action-items` - Get action items
- `GET /api/meetings/{id}` - Get full meeting details

### Shadow Chat
- `POST /api/meetings/{id}/chat` - Send message
- `GET /api/meetings/{id}/chat/history` - Get chat history

### Memory
- `GET /api/memory/search` - Search past meetings
- `POST /api/memory/store` - Store meeting in memory

### Automation
- `POST /api/automation/create-tasks` - Create tasks
- `POST /api/automation/send-email` - Send follow-up email

## Security

- PII masking before storage (emails, phone numbers)
- Configurable security policies
- Data sanitization
- CORS protection

## Scalability Considerations

- Vector database supports horizontal scaling (ChromaDB)
- Stateless backend (can scale horizontally)
- Database connection pooling
- Async processing for long-running tasks
- Caching layer can be added (Redis)

## Future Enhancements

- Real-time WebSocket for live transcription
- Multi-user meeting support
- Video processing
- Advanced knowledge graph
- Integration with calendar systems
- Mobile app
- Multi-language support
