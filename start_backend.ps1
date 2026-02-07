# Start Backend Server Script
# This script activates venv and starts the Django development server

Write-Host "🚀 Starting Crop Disease Detection Backend..." -ForegroundColor Green
Write-Host ""

# Navigate to backend directory
Set-Location "C:\Users\SRIKANTH\OneDrive\Documents\Tarp2\backend"

# Start Django server
Write-Host "✅ Starting Django server on http://localhost:8000" -ForegroundColor Cyan
& "C:\Users\SRIKANTH\OneDrive\Documents\Tarp2\venv\Scripts\python.exe" manage.py runserver 0.0.0.0:8000
