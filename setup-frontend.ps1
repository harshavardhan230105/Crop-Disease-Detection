# Frontend Setup Script for Windows PowerShell

Write-Host "=========================================" -ForegroundColor Green
Write-Host "Crop Disease Detection - Frontend Setup" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green

# Navigate to frontend directory
Set-Location -Path "frontend"

# Install dependencies
Write-Host "`nInstalling Node.js dependencies..." -ForegroundColor Yellow
npm install

Write-Host "`n=========================================" -ForegroundColor Green
Write-Host "Frontend setup complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Review frontend/.env for API URLs" -ForegroundColor White
Write-Host "2. Run: npm start (for development)" -ForegroundColor White
Write-Host "3. Run: npm run build (for production)" -ForegroundColor White
Write-Host "`nThe app will open at http://localhost:3000" -ForegroundColor Yellow
