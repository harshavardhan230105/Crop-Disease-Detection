# Backend Setup Script for Windows PowerShell

Write-Host "========================================" -ForegroundColor Green
Write-Host "Crop Disease Detection - Backend Setup" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

# Navigate to backend directory
Set-Location -Path "backend"

# Activate virtual environment
Write-Host "`nActivating virtual environment..." -ForegroundColor Yellow
.\venv\Scripts\Activate.ps1

# Install dependencies
Write-Host "`nInstalling Python dependencies..." -ForegroundColor Yellow
pip install -r requirements.txt

# Create .env file if it doesn't exist
if (-Not (Test-Path ".env")) {
    Write-Host "`nCreating .env file from template..." -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
    Write-Host "IMPORTANT: Please edit .env file and add your credentials!" -ForegroundColor Red
} else {
    Write-Host "`n.env file already exists" -ForegroundColor Green
}

# Create ml_models directory
if (-Not (Test-Path "ml_models")) {
    Write-Host "`nCreating ml_models directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path "ml_models"
    Write-Host "IMPORTANT: Place your YOLO model file in backend/ml_models/" -ForegroundColor Red
}

# Run migrations
Write-Host "`nRunning database migrations..." -ForegroundColor Yellow
python manage.py makemigrations
python manage.py migrate

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "Backend setup complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Edit backend/.env with your credentials" -ForegroundColor White
Write-Host "2. Place your YOLO model in backend/ml_models/" -ForegroundColor White
Write-Host "3. Update backend/detection/utils.py to load your model" -ForegroundColor White
Write-Host "4. Run: python manage.py createsuperuser (optional)" -ForegroundColor White
Write-Host "5. Run: daphne -b 0.0.0.0 -p 8000 crop_disease_project.asgi:application" -ForegroundColor White
