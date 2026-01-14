# Setup Instructions

## Quick Start

### 1. Backend Setup

```bash
# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Install FFmpeg (required for audio processing)
# Windows: Download from https://ffmpeg.org/download.html and add to PATH
# macOS: brew install ffmpeg
# Linux: sudo apt-get install ffmpeg

# Create .env file
# Copy .env.example to .env and add your OpenAI API key
# OPENAI_API_KEY=your_key_here

# Initialize database (automatic on first run)
# Or run: python -c "from backend.database import init_db; init_db()"

# Start backend server
uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000
```

### 2. Frontend Setup

```bash
# Navigate to frontend directory
cd frontend

# Install dependencies
npm install

# Start development server
npm start
```

The frontend will be available at http://localhost:3000
The backend API will be available at http://localhost:8000
API documentation: http://localhost:8000/docs

## Testing with Sample Data

1. Start a new meeting in the web UI
2. Navigate to the Transcript tab
3. Copy and paste the content from `sample_data/sample_meeting.txt`
4. Click "Save Transcript"
5. Click "End Meeting" to process with all agents
6. Review the generated summary, action items, and risks

## Environment Variables

Required:
- `OPENAI_API_KEY`: Your OpenAI API key (required)

Optional:
- `ASSEMBLYAI_API_KEY`: For enhanced transcription (optional)
- `LLM_MODEL`: LLM model to use (default: gpt-4-turbo-preview)
- `EMBEDDING_MODEL`: Embedding model (default: text-embedding-3-small)

## Troubleshooting

### Audio Processing Issues
- Ensure FFmpeg is installed and in your PATH
- Check that audio file formats are supported (WAV, MP3, M4A)
- For Windows, download FFmpeg from https://ffmpeg.org/download.html

### Database Issues
- If you see database errors, delete `meetings.db` and restart
- The database will be recreated automatically

### Vector Database Issues
- If ChromaDB has issues, delete the `chroma_db` folder
- It will be recreated on next run

### API Key Issues
- Ensure `.env` file exists in project root
- Check that API key is valid and has credits
- Verify the key is set correctly: `OPENAI_API_KEY=sk-...`

## Production Deployment

For production:
1. Set `ENVIRONMENT=production` in .env
2. Use a production database (PostgreSQL recommended)
3. Set up proper CORS origins
4. Use environment variables for all secrets
5. Enable HTTPS
6. Set up proper logging and monitoring
