Write-Host "=== UNIVERSITY SOA MANAGEMENT ===" -ForegroundColor Green
Write-Host

Write-Host "1. Start services" -ForegroundColor Cyan
Write-Host "2. Stop services" -ForegroundColor Cyan
Write-Host "3. Check status" -ForegroundColor Cyan
Write-Host "4. View logs" -ForegroundColor Cyan
Write-Host "5. Test services" -ForegroundColor Cyan
Write-Host "6. Open in browser" -ForegroundColor Cyan
Write-Host "7. Exit" -ForegroundColor Cyan
Write-Host

$choice = Read-Host "Enter choice (1-7)"

switch ($choice) {
    "1" {
        Write-Host "Starting services..." -ForegroundColor Yellow
        docker-compose -f docker\docker-compose.yml up -d
        Start-Sleep -Seconds 30
        docker-compose -f docker\docker-compose.yml ps
    }
    "2" {
        Write-Host "Stopping services..." -ForegroundColor Yellow
        docker-compose -f docker\docker-compose.yml down
    }
    "3" {
        Write-Host "Service status:" -ForegroundColor Yellow
        docker-compose -f docker\docker-compose.yml ps
    }
    "4" {
        Write-Host "View logs for:" -ForegroundColor Yellow
        Write-Host "1. Student Service"
        Write-Host "2. Grade Service" 
        Write-Host "3. MongoDB"
        Write-Host "4. All"
        $logChoice = Read-Host "Enter choice (1-4)"
        
        switch ($logChoice) {
            "1" { docker-compose -f docker\docker-compose.yml logs student-service }
            "2" { docker-compose -f docker\docker-compose.yml logs grade-service }
            "3" { docker-compose -f docker\docker-compose.yml logs mongodb }
            "4" { docker-compose -f docker\docker-compose.yml logs }
        }
    }
    "5" {
        Write-Host "Testing services..." -ForegroundColor Yellow
        try {
            $response = Invoke-RestMethod -Uri "http://localhost:3000/api/health" -TimeoutSec 5
            Write-Host "✅ Student Service: $($response.status)" -ForegroundColor Green
        } catch {
            Write-Host "❌ Student Service: Not responding" -ForegroundColor Red
        }
        
        try {
            $response = Invoke-RestMethod -Uri "http://localhost:8000/api/health" -TimeoutSec 5
            Write-Host "✅ Grade Service: $($response.status)" -ForegroundColor Green
        } catch {
            Write-Host "❌ Grade Service: Not responding" -ForegroundColor Red
        }
        
        Write-Host "`nTesting API endpoints..." -ForegroundColor Yellow
        try {
            $response = Invoke-RestMethod -Uri "http://localhost:3000/api/students" -TimeoutSec 5
            Write-Host "✅ Students API: $($response.count) students found" -ForegroundColor Green
        } catch {
            Write-Host "❌ Students API: Error" -ForegroundColor Red
        }
    }
    "6" {
        Write-Host "Opening in browser..." -ForegroundColor Yellow
        Start-Process "http://localhost:3000"
        Start-Process "http://localhost:8000/docs"
    }
    "7" {
        Write-Host "Goodbye!" -ForegroundColor Green
        exit
    }
    default {
        Write-Host "Invalid choice" -ForegroundColor Red
    }
}

Write-Host "`nPress any key to continue..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
