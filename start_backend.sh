#!/bin/bash
# Start backend server script

# Activate virtual environment if it exists
if [ -d "venv" ]; then
    source venv/bin/activate
fi

# Check if .env exists
if [ ! -f ".env" ]; then
    echo "Warning: .env file not found. Please create it with your API keys."
fi

# Start the server
echo "Starting backend server..."
uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000
