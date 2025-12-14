# DÉMONSTRATION PROJET SOA - Université
Clear-Host
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "      PRÉSENTATION PROJET SOA" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan

# 1. Architecture Docker
Write-Host "`n1️⃣ ARCHITECTURE DOCKER" -ForegroundColor Green
docker-compose ps
Write-Host ""

# 2. Services individuels
Write-Host "2️⃣ SERVICES DÉVELOPPÉS" -ForegroundColor Green
Write-Host "• Student Service: API REST (Node.js/Express)" -ForegroundColor White
Write-Host "  ↳ Port: 3000, Techno: MongoDB" -ForegroundColor Gray
Write-Host "• Grade Service:   API REST (Python/FastAPI)" -ForegroundColor White
Write-Host "  ↳ Port: 8000, Documentation: Swagger" -ForegroundColor Gray
Write-Host "• Course Service:  Service SOAP (Java/JAX-WS)" -ForegroundColor White
Write-Host "  ↳ Port: 8083, WSDL: Disponible" -ForegroundColor Gray
Write-Host ""

# 3. Démos dans le navigateur
Write-Host "3️⃣ DÉMONSTRATION LIVE" -ForegroundColor Green
Write-Host "Ouvre les URLs suivantes:" -ForegroundColor White
Write-Host "1. http://localhost:3000 - Student Service" -ForegroundColor Cyan
Write-Host "2. http://localhost:8000/docs - Grade Service (Swagger)" -ForegroundColor Cyan
Write-Host "3. http://localhost:8083/courseService - SOAP WSDL" -ForegroundColor Cyan
Write-Host ""

# 4. Interopérabilité
Write-Host "4️⃣ INTEROPÉRABILITÉ" -ForegroundColor Green
Write-Host "• Réseau Docker: soa-network" -ForegroundColor White
Write-Host "• Communication REST ↔ SOAP" -ForegroundColor White
Write-Host "• Base de données MongoDB partagée" -ForegroundColor White
Write-Host ""

Write-Host "✅ PROJET COMPLET ET FONCTIONNEL!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
