# Script de test pour la présentation
Write-Host "=== DÉMONSTRATION PROJET SOA ===" -ForegroundColor Cyan
Write-Host "Date: $(Get-Date)"`n

# 1. Architecture Docker
Write-Host "1. ARCHITECTURE DOCKER:" -ForegroundColor Yellow
docker-compose ps
Write-Host ""

# 2. Services REST
Write-Host "2. SERVICES REST:" -ForegroundColor Yellow
Write-Host "• Student Service: http://localhost:3000" -ForegroundColor White
Write-Host "• Grade Service:   http://localhost:8000/docs" -ForegroundColor White
Write-Host ""

# 3. Service SOAP
Write-Host "3. SERVICE SOAP:" -ForegroundColor Yellow
Write-Host "• Course Service:  http://localhost:8083/courseService?wsdl" -ForegroundColor White
Write-Host "• Type: SOAP Web Service" -ForegroundColor White
Write-Host "• Technologie: Java JAX-WS" -ForegroundColor White
Write-Host ""

# 4. Interopérabilité
Write-Host "4. INTEROPÉRABILITÉ:" -ForegroundColor Yellow
Write-Host "• Réseau Docker: soa-network" -ForegroundColor White
Write-Host "• Communication: REST ↔ SOAP" -ForegroundColor White
Write-Host "• MongoDB partagé" -ForegroundColor White
Write-Host ""

Write-Host "✅ PROJET PRÊT POUR LA PRÉSENTATION!" -ForegroundColor Green
