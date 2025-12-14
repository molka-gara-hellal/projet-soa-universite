@echo off
chcp 65001 > nul
echo ================================================
echo   UNIVERSITY SOA SYSTEM - STARTUP SCRIPT
echo ================================================
echo.

echo [1/6] Checking Docker...
docker --version
if errorlevel 1 (
    echo ERROR: Docker is not running!
    echo Please start Docker Desktop first.
    pause
    exit /b 1
)

echo.
echo [2/6] Stopping any existing containers...
docker-compose -f docker\docker-compose-simple.yml down 2>nul

echo.
echo [3/6] Building Docker images...
echo This may take a few minutes...
docker-compose -f docker\docker-compose-simple.yml build

if errorlevel 1 (
    echo ERROR: Build failed!
    echo.
    echo Checking Dockerfiles...
    echo.
    echo Student Service Dockerfile:
    type services\student-service\Dockerfile
    echo.
    echo Grade Service Dockerfile:
    type services\grade-service\Dockerfile
    pause
    exit /b 1
)

echo.
echo [4/6] Starting services...
docker-compose -f docker\docker-compose-simple.yml up -d

if errorlevel 1 (
    echo ERROR: Failed to start services!
    pause
    exit /b 1
)

echo.
echo [5/6] Waiting for services to start (40 seconds)...
timeout /t 40 /nobreak > nul

echo.
echo [6/6] Verifying services...
echo.
echo Running containers:
docker-compose -f docker\docker-compose-simple.yml ps

echo.
echo ================================================
echo   SERVICES AVAILABLE
echo ================================================
echo.
echo 1. STUDENT SERVICE:
echo    - Main URL:    http://localhost:3000
echo    - Students:    http://localhost:3000/api/students
echo    - Health:      http://localhost:3000/api/health
echo.
echo 2. GRADE SERVICE:
echo    - Main URL:    http://localhost:8000
echo    - Docs:        http://localhost:8000/docs
echo    - Grades:      http://localhost:8000/api/grades
echo    - Health:      http://localhost:8000/api/health
echo.
echo 3. MONGODB DATABASE:
echo    - Port:        27017
echo    - Database:    students
echo.
echo ================================================
echo   QUICK TEST
echo ================================================
echo.
echo Testing Student Service...
curl http://localhost:3000/api/health
echo.
echo Testing Grade Service...
curl http://localhost:8000/api/health
echo.
pause
