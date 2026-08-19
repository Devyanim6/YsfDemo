@echo off
title TalentPulse - Starting Full Stack Application
echo ==============================================================================
echo  Launching TalentPulse Employee Management System
echo  Backend: Spring Boot 3 (Port 8080)
echo  Frontend: React + Vite (Port 5173)
echo ==============================================================================

cd /d "%~dp0backend"
echo [1/2] Starting Spring Boot Backend in a new window...
start "TalentPulse Backend (Port 8080)" cmd /k "mvnw.cmd spring-boot:run"

cd /d "%~dp0frontend"
echo [2/2] Starting React Frontend in a new window...
start "TalentPulse Frontend (Port 5173)" cmd /k "npm run dev"

echo.
echo Application instances started!
echo Frontend will be accessible at: http://localhost:5173/
echo Backend REST API at:           http://localhost:8080/api/employees
echo Swagger UI at:                 http://localhost:8080/swagger-ui/index.html
echo.
pause
