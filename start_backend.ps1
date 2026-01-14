# PowerShell script to start the backend
# Usage: .\start_backend.ps1

# Check if venv exists
if (-not (Test-Path "venv\Scripts\Activate.ps1")) {
    Write-Host "Virtual environment not found. Creating..."
    python -m venv venv
    Write-Host "Installing dependencies..."
    & "venv\Scripts\python.exe" -m pip install --upgrade pip
    & "venv\Scripts\python.exe" -m pip install -r requirements-minimal.txt
}

# Activate virtual environment
Write-Host "Activating virtual environment..."
& "venv\Scripts\Activate.ps1"

# Check for .env file
if (-not (Test-Path ".env")) {
    Write-Host "Warning: .env file not found!"
    Write-Host "Please create .env file with your OPENAI_API_KEY"
    Write-Host "Example: OPENAI_API_KEY=your_key_here"
    pause
}

# Start the backend
Write-Host "Starting backend server..."
Write-Host "Server will be available at: http://localhost:8000"
Write-Host "API docs at: http://localhost:8000/docs"
Write-Host "Press Ctrl+C to stop the server`n"

uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000
