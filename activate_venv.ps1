# PowerShell script to activate virtual environment
# Usage: .\activate_venv.ps1

if (Test-Path "venv\Scripts\Activate.ps1") {
    Write-Host "Activating virtual environment..."
    & "venv\Scripts\Activate.ps1"
    Write-Host "Virtual environment activated!"
    Write-Host "Python location:"
    python --version
    Write-Host "`nTo deactivate later, type: deactivate"
} else {
    Write-Host "Error: Virtual environment not found!"
    Write-Host "Creating virtual environment..."
    python -m venv venv
    Write-Host "Virtual environment created. Run this script again to activate."
}
