# ===================================
# DÉMARRAGE RAPIDE - PRÉSENTATION SOA
# ===================================

Write-Host "🎓 PRÉPARATION PRÉSENTATION SOA" -ForegroundColor Cyan
Write-Host "Date: 15 Décembre 2024" -ForegroundColor Yellow

# 1. Démarrer Docker Desktop (faire manuellement)
Write-Host "`n1. ✅ Assure-toi que Docker Desktop est ouvert" -ForegroundColor Green

# 2. Démarrer les services
Write-Host "`n2. 🚀 Démarrage des services SOA..." -ForegroundColor Yellow
cd "C:\Users\molka_14env8d\Desktop\SOA_Project_Final"
docker-compose -f docker/docker-compose.yml up -d

# Attendre
Write-Host "   ⏳ Attente du démarrage (10 secondes)..." -ForegroundColor Gray
Start-Sleep -Seconds 10

# 3. Vérification
Write-Host "`n3. 🔍 Vérification des services..." -ForegroundColor Yellow
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

# 4. Test rapide
Write-Host "`n4. 🎯 Test rapide des services:" -ForegroundColor Yellow

# Auth Service
try {
    $health = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/health" -Method Get -TimeoutSec 2
    Write-Host "   ✅ Auth Service: $($health.status)" -ForegroundColor Green
} catch { Write-Host "   ❌ Auth Service" -ForegroundColor Red }

# Student Service
try {
    $students = Invoke-RestMethod -Uri "http://localhost:3001/students" -Method Get -TimeoutSec 2
    Write-Host "   ✅ Student Service: $($students.Count) étudiants" -ForegroundColor Green
} catch { Write-Host "   ❌ Student Service" -ForegroundColor Red }

Write-Host "`n" + "="*40
Write-Host "✅ PRÊT POUR LA PRÉSENTATION !" -ForegroundColor Green
Write-Host "🎤 Bonne chance !" -ForegroundColor Cyan
