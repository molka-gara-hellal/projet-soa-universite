Write-Host "=== UNIVERSITY SOA - SIMPLE START ===" -ForegroundColor Green
Write-Host

# 1. Arrêter tout ce qui existe
Write-Host "[1/4] Stopping existing containers..." -ForegroundColor Yellow
docker-compose -f docker\docker-compose.yml down 2>$null
docker stop test-mongo 2>$null
docker rm test-mongo 2>$null

# 2. Construire
Write-Host "`n[2/4] Building images..." -ForegroundColor Yellow
docker-compose -f docker\docker-compose.yml build

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Build failed!" -ForegroundColor Red
    exit 1
}

# 3. Démarrer
Write-Host "`n[3/4] Starting services..." -ForegroundColor Yellow
docker-compose -f docker\docker-compose.yml up -d

# 4. Attendre et vérifier
Write-Host "`n[4/4] Waiting for startup (50 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 50

Write-Host "`n=== STATUS ===" -ForegroundColor Green
docker-compose -f docker\docker-compose.yml ps

Write-Host "`n=== TESTING ===" -ForegroundColor Green

# Tester MongoDB
try {
    docker exec mongodb-university mongosh --eval "db.version()" 2>$null
    Write-Host "✅ MongoDB: Running" -ForegroundColor Green
} catch {
    Write-Host "❌ MongoDB: Not responding" -ForegroundColor Red
}

# Tester Student Service
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/health" -TimeoutSec 5
    Write-Host "✅ Student Service: $($response.status)" -ForegroundColor Green
} catch {
    Write-Host "❌ Student Service: Not responding" -ForegroundColor Red
}

# Tester Grade Service
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8000/api/health" -TimeoutSec 5
    Write-Host "✅ Grade Service: $($response.status)" -ForegroundColor Green
} catch {
    Write-Host "❌ Grade Service: Not responding" -ForegroundColor Red
}

Write-Host "`n=== URLs ===" -ForegroundColor Green
Write-Host "Student Service: http://localhost:3000" -ForegroundColor Cyan
Write-Host "Grade Service:   http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host "MongoDB:         localhost:27017" -ForegroundColor Cyan
Write-Host
Write-Host "=== COMMANDS ===" -ForegroundColor Green
Write-Host "View logs:   docker-compose logs" -ForegroundColor White
Write-Host "Stop:        docker-compose down" -ForegroundColor White
Write-Host
pause
