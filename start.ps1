Write-Host "=== UNIVERSITY SOA SYSTEM - STARTUP ===" -ForegroundColor Green
Write-Host

# 1. Vérifier Docker
Write-Host "[1/6] Checking Docker..." -ForegroundColor Yellow
docker --version
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Docker is not running!" -ForegroundColor Red
    Write-Host "Please start Docker Desktop first." -ForegroundColor Yellow
    pause
    exit 1
}

# 2. Arrêter les conteneurs existants
Write-Host "`n[2/6] Stopping any existing containers..." -ForegroundColor Yellow
docker-compose -f docker/docker-compose-simple.yml down 2>$null

# 3. Construire les images
Write-Host "`n[3/6] Building Docker images..." -ForegroundColor Yellow
Write-Host "This may take a few minutes..." -ForegroundColor Gray
docker-compose -f docker/docker-compose-simple.yml build

if ($LASTEXITCODE -ne 0) {
    Write-Host "`nERROR: Build failed!" -ForegroundColor Red
    Write-Host "`nChecking Dockerfiles..." -ForegroundColor Yellow
    
    Write-Host "`nStudent Service Dockerfile:" -ForegroundColor Cyan
    Get-Content services/student-service/Dockerfile
    
    Write-Host "`nGrade Service Dockerfile:" -ForegroundColor Cyan
    Get-Content services/grade-service/Dockerfile
    
    Write-Host "`nPress any key to continue..." -ForegroundColor Yellow
    pause
    exit 1
}

# 4. Démarrer les services
Write-Host "`n[4/6] Starting services..." -ForegroundColor Yellow
docker-compose -f docker/docker-compose-simple.yml up -d

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to start services!" -ForegroundColor Red
    pause
    exit 1
}

# 5. Attendre
Write-Host "`n[5/6] Waiting for services to start (45 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 45

# 6. Vérifier
Write-Host "`n[6/6] Verifying services..." -ForegroundColor Yellow
docker-compose -f docker/docker-compose-simple.yml ps

Write-Host "`n=== SERVICES AVAILABLE ===" -ForegroundColor Green
Write-Host
Write-Host "1. STUDENT SERVICE:" -ForegroundColor Cyan
Write-Host "   - Main URL:    http://localhost:3000" -ForegroundColor White
Write-Host "   - Students:    http://localhost:3000/api/students" -ForegroundColor White
Write-Host "   - Health:      http://localhost:3000/api/health" -ForegroundColor White
Write-Host
Write-Host "2. GRADE SERVICE:" -ForegroundColor Cyan
Write-Host "   - Main URL:    http://localhost:8000" -ForegroundColor White
Write-Host "   - Docs:        http://localhost:8000/docs" -ForegroundColor White
Write-Host "   - Grades:      http://localhost:8000/api/grades" -ForegroundColor White
Write-Host "   - Health:      http://localhost:8000/api/health" -ForegroundColor White
Write-Host
Write-Host "3. MONGODB DATABASE:" -ForegroundColor Cyan
Write-Host "   - Port:        27017" -ForegroundColor White
Write-Host

# Tester
Write-Host "=== TESTING SERVICES ===" -ForegroundColor Green
Write-Host

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/health" -TimeoutSec 5
    Write-Host "✅ Student Service: $($response.status)" -ForegroundColor Green
} catch {
    Write-Host "❌ Student Service not responding" -ForegroundColor Red
    Write-Host "Logs: docker-compose logs student-service" -ForegroundColor Yellow
}

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8000/api/health" -TimeoutSec 5
    Write-Host "✅ Grade Service: $($response.status)" -ForegroundColor Green
} catch {
    Write-Host "❌ Grade Service not responding" -ForegroundColor Red
    Write-Host "Logs: docker-compose logs grade-service" -ForegroundColor Yellow
}

Write-Host "`n=== DONE ===" -ForegroundColor Green
Write-Host "Open your browser and visit:" -ForegroundColor White
Write-Host "- http://localhost:3000" -ForegroundColor Cyan
Write-Host "- http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host
pause
