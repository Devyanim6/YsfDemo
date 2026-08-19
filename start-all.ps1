# PowerShell 1-Click Launcher for TalentPulse EMS
$RootDir = $PSScriptRoot

Write-Host "==============================================================================" -ForegroundColor Cyan
Write-Host " Launching TalentPulse Employee Management System" -ForegroundColor Green
Write-Host " Backend: Spring Boot 3 (Port 8080)" -ForegroundColor Yellow
Write-Host " Frontend: React + Vite (Port 5173)" -ForegroundColor Yellow
Write-Host "==============================================================================" -ForegroundColor Cyan

# Start Backend
Write-Host "[1/2] Starting Spring Boot Backend in a new process..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$RootDir\backend'; .\mvnw.ps1 spring-boot:run"

# Start Frontend
Write-Host "[2/2] Starting React Frontend in a new process..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$RootDir\frontend'; npm run dev"

Write-Host ""
Write-Host "Both processes launched!" -ForegroundColor Green
Write-Host "  -> Frontend App: http://localhost:5173/" -ForegroundColor White
Write-Host "  -> Backend API:  http://localhost:8080/api/employees" -ForegroundColor White
Write-Host "  -> Swagger UI:   http://localhost:8080/swagger-ui/index.html" -ForegroundColor White
