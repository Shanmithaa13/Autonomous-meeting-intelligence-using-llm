@echo off
REM Start backend server script for Windows

REM Activate virtual environment if it exists
if exist venv\Scripts\activate.bat (
    call venv\Scripts\activate.bat
)

REM Check if .env exists
if not exist .env (
    echo Warning: .env file not found. Please create it with your API keys.
)

REM Start the server
echo Starting backend server...
uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000
