# Quick Start Script - Run both backend and frontend

Write-Host "==========================================" -ForegroundColor Green
Write-Host "Crop Disease Detection - Starting Services" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

# Start Backend in a new window
Write-Host "`nStarting Backend Server..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\backend'; .\venv\Scripts\Activate.ps1; daphne -b 0.0.0.0 -p 8000 crop_disease_project.asgi:application"

# Wait a moment for backend to start
Start-Sleep -Seconds 3

# Start Frontend in a new window
Write-Host "Starting Frontend Server..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\frontend'; npm start"

Write-Host "`n==========================================" -ForegroundColor Green
Write-Host "Both servers are starting..." -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host "`nBackend: http://localhost:8000" -ForegroundColor Cyan
Write-Host "Frontend: http://localhost:3000" -ForegroundColor Cyan
Write-Host "Admin: http://localhost:8000/admin" -ForegroundColor Cyan
