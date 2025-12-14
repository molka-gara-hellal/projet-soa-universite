# ============================================
# SCRIPT DE TEST POUR PRÉSENTATION SOA
# ============================================

Write-Host "🎓 PROJET SOA - TEST DE PRÉSENTATION" -ForegroundColor Cyan
Write-Host "=" * 50

# 1. Afficher l'architecture Docker
Write-Host "`n1. 🐳 ARCHITECTURE DOCKER:" -ForegroundColor Yellow
docker ps --format "table {{.Names}}\t{{.Ports}}\t{{.Status}}"

# 2. Tester Auth Service
Write-Host "`n2. 🔐 AUTH SERVICE (Port 8081):" -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/health" -Method Get -TimeoutSec 3
    Write-Host "   ✅ Health: $($health.status)" -ForegroundColor Green
} catch { Write-Host "   ❌ Service non disponible" -ForegroundColor Red }

# 3. Tester Login
Write-Host "`n3. 🔑 LOGIN JWT:" -ForegroundColor Yellow
try {
    $login = @{username="admin";password="admin123"} | ConvertTo-Json
    $token = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/login" -Method Post -Body $login -ContentType "application/json" -TimeoutSec 3
    Write-Host "   ✅ Login réussi!" -ForegroundColor Green
    Write-Host "   Rôle: $($token.role)" -ForegroundColor Gray
} catch { Write-Host "   ❌ Login échoué" -ForegroundColor Red }

# 4. Tester Student Service
Write-Host "`n4. 👨‍🎓 STUDENT SERVICE (Port 3001):" -ForegroundColor Yellow
try {
    $students = Invoke-RestMethod -Uri "http://localhost:3001/students" -Method Get -TimeoutSec 3
    Write-Host "   ✅ Étudiants: $($students.Count) trouvés" -ForegroundColor Green
} catch { Write-Host "   ❌ Service non disponible" -ForegroundColor Red }

# 5. Tester Grade Service
Write-Host "`n5. 📊 GRADE SERVICE (Port 8001):" -ForegroundColor Yellow
try {
    $grade = Invoke-RestMethod -Uri "http://localhost:8001/health" -Method Get -TimeoutSec 3
    Write-Host "   ✅ Health: $($grade.status)" -ForegroundColor Green
} catch { Write-Host "   ❌ Service non disponible" -ForegroundColor Red }

# 6. Tester Course Service
Write-Host "`n6. 📚 COURSE SERVICE (Port 8084):" -ForegroundColor Yellow
try {
    $course = Invoke-WebRequest -Uri "http://localhost:8084" -Method Get -TimeoutSec 3
    Write-Host "   ✅ Service disponible" -ForegroundColor Green
} catch { Write-Host "   ❌ Service non disponible" -ForegroundColor Red }

Write-Host "`n" + "=" * 50
Write-Host "✅ TEST TERMINÉ - PRÊT POUR PRÉSENTATION" -ForegroundColor Green
