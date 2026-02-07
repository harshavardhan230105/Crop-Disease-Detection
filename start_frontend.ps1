# Start Frontend Server Script
# This script starts the React development server

Write-Host "🌐 Starting Crop Disease Detection Frontend..." -ForegroundColor Green
Write-Host ""

# Navigate to frontend directory
Set-Location "C:\Users\SRIKANTH\OneDrive\Documents\Tarp2\frontend"

# Start React server
Write-Host "✅ Starting React dev server on http://localhost:3000" -ForegroundColor Cyan
npm start
