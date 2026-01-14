"""Setup script for the project."""
import os
import sys

def check_python_version():
    """Check if Python version is 3.10+."""
    if sys.version_info < (3, 10):
        print("Error: Python 3.10 or higher is required.")
        sys.exit(1)
    print(f"✓ Python {sys.version_info.major}.{sys.version_info.minor} detected")

def check_env_file():
    """Check if .env file exists."""
    if not os.path.exists(".env"):
        print("⚠ Warning: .env file not found. Creating from template...")
        if os.path.exists(".env.example"):
            import shutil
            shutil.copy(".env.example", ".env")
            print("✓ Created .env file. Please edit it with your API keys.")
        else:
            print("⚠ .env.example not found. Please create .env manually.")
    else:
        print("✓ .env file exists")

def create_directories():
    """Create necessary directories."""
    dirs = ["chroma_db", "sample_data"]
    for dir_name in dirs:
        if not os.path.exists(dir_name):
            os.makedirs(dir_name)
            print(f"✓ Created directory: {dir_name}")
        else:
            print(f"✓ Directory exists: {dir_name}")

def main():
    print("Setting up LLM Meeting Assistant...")
    print("-" * 40)
    
    check_python_version()
    check_env_file()
    create_directories()
    
    print("-" * 40)
    print("Setup complete!")
    print("\nNext steps:")
    print("1. Edit .env file with your OpenAI API key")
    print("2. Install backend dependencies: pip install -r requirements.txt")
    print("3. Install frontend dependencies: cd frontend && npm install")
    print("4. Start backend: uvicorn backend.main:app --reload")
    print("5. Start frontend: cd frontend && npm start")

if __name__ == "__main__":
    main()
