# Quick Start Guide

## 🚀 Get Started in 5 Minutes

### Step 1: Setup Environment

```bash
# Clone or navigate to project directory
cd Assignment_Dataanalystintern

# Create virtual environment
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

# Install Python dependencies
pip install -r requirements.txt

# Install FFmpeg (required for audio processing)
# Windows: Download from https://ffmpeg.org/download.html
# macOS: brew install ffmpeg
# Linux: sudo apt-get install ffmpeg
```

### Step 2: Configure API Keys

Create a `.env` file in the project root:

```env
OPENAI_API_KEY=your_openai_api_key_here
```

Optional:
```env
ASSEMBLYAI_API_KEY=your_assemblyai_key_here
```

### Step 3: Start Backend

```bash
# Option 1: Using uvicorn directly
uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000

# Option 2: Using start script
# Windows:
start_backend.bat
# macOS/Linux:
bash start_backend.sh
```

Backend will be running at: http://localhost:8000
API docs at: http://localhost:8000/docs

### Step 4: Start Frontend

Open a new terminal:

```bash
cd frontend
npm install
npm start
```

Frontend will open at: http://localhost:3000

## 🧪 Test the Application

1. **Start a Meeting**
   - Click "Start New Meeting" on the dashboard

2. **Add Transcript**
   - Navigate to Transcript tab
   - Copy content from `sample_data/sample_meeting.txt`
   - Paste into transcript field
   - Click "Save Transcript"

3. **Use Shadow Chat**
   - Go to Shadow Chat tab
   - Ask: "What were the main decisions made?"
   - See AI response based on transcript

4. **Process Meeting**
   - Click "End Meeting" button
   - Wait for processing (takes ~30 seconds)
   - View generated:
     - Summary
     - Action Items
     - Risks/Conflicts

5. **Try Automation**
   - Click "Create Trello Tasks" (mock)
   - Click "Send Email" (mock)

## 📝 Features Overview

✅ **Multimodal Input**
   - Upload audio files (WAV, MP3, M4A)
   - Type/paste text transcripts

✅ **Live Processing**
   - Real-time transcript updates
   - Shadow chat during meetings

✅ **Intelligent Agents**
   - Auto-summarization
   - Action item extraction
   - Risk detection
   - Fact-checking

✅ **Memory System**
   - Vector database (ChromaDB)
   - Context retrieval from past meetings
   - Knowledge graph building

✅ **Security**
   - PII masking (emails, phone numbers)
   - Data sanitization

✅ **Automation**
   - Task creation (Trello/Jira - mock)
   - Email sending (Gmail - mock)

## 🔧 Troubleshooting

**Issue: "Module not found"**
- Make sure virtual environment is activated
- Run `pip install -r requirements.txt`

**Issue: "API key error"**
- Check `.env` file exists in project root
- Verify API key is correct
- Ensure no extra spaces in `.env`

**Issue: "FFmpeg not found"**
- Install FFmpeg and add to PATH
- Restart terminal after installation

**Issue: "Database locked"**
- Stop backend server
- Delete `meetings.db` if needed
- Restart server

**Issue: "CORS error"**
- Ensure backend is running on port 8000
- Check frontend proxy in `package.json`

## 📚 Next Steps

- Read `README.md` for full documentation
- Check `ARCHITECTURE.md` for system design
- See `SETUP_INSTRUCTIONS.md` for detailed setup
- Review `PROJECT_STRUCTURE.md` for code organization

## 🎯 Example Workflow

1. Start meeting → Get meeting ID
2. Upload audio OR paste transcript
3. Use shadow chat to ask questions during meeting
4. End meeting → All agents process automatically
5. Review summary, action items, and risks
6. Create tasks in Trello/Jira
7. Send follow-up email

## 💡 Tips

- Sample transcript is in `sample_data/sample_meeting.txt`
- API documentation at `/docs` endpoint
- Shadow chat works best with longer transcripts
- Processing takes time - be patient on first run
