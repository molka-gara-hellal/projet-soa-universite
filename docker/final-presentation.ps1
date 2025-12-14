Clear-Host
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "       PRÉSENTATION FINALE - PROJET SOA" -ForegroundColor Yellow
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "Matière: Architecture SOA et Services Web" -ForegroundColor White
Write-Host "Étudiant: [Ton Nom]" -ForegroundColor White
Write-Host "Date: $(Get-Date -Format 'dd/MM/yyyy')"`n -ForegroundColor White

Write-Host "1️⃣ ARCHITECTURE DOCKER" -ForegroundColor Green
docker-compose ps
Write-Host ""

Write-Host "2️⃣ SERVICES DÉVELOPPÉS" -ForegroundColor Green
Write-Host "• MongoDB: Base de données NoSQL (port 27017)" -ForegroundColor White
Write-Host "• Student Service: API REST Node.js/Express (port 3000)" -ForegroundColor White
Write-Host "• Grade Service: API REST Python/FastAPI (port 8000)" -ForegroundColor White
Write-Host "• Course Service: Service SOAP Java/JAX-WS (port 8083)" -ForegroundColor White
Write-Host ""

Write-Host "3️⃣ TECHNOLOGIES UTILISÉES" -ForegroundColor Green
Write-Host "✓ Docker & Docker Compose" -ForegroundColor White
Write-Host "✓ Java 17 + JAX-WS (SOAP)" -ForegroundColor White
Write-Host "✓ Node.js + Express (REST)" -ForegroundColor White
Write-Host "✓ Python + FastAPI (REST)" -ForegroundColor White
Write-Host "✓ MongoDB (NoSQL)" -ForegroundColor White
Write-Host ""

Write-Host "4️⃣ DÉMONSTRATION LIVE" -ForegroundColor Green
Write-Host "Ouvrez ces URLs dans le navigateur :" -ForegroundColor Cyan
Write-Host "a) http://localhost:8083 - Service SOAP (Page d'accueil)" -ForegroundColor White
Write-Host "b) http://localhost:8083/courseService - WSDL SOAP" -ForegroundColor White
Write-Host "c) http://localhost:3000 - Student Service (REST)" -ForegroundColor White
Write-Host "d) http://localhost:8000/docs - Grade Service (Swagger)" -ForegroundColor White
Write-Host ""

Write-Host "5️⃣ INTEROPÉRABILITÉ" -ForegroundColor Green
Write-Host "• Architecture microservices" -ForegroundColor White
Write-Host "• Communication REST ↔ SOAP" -ForegroundColor White
Write-Host "• Réseau Docker: soa-network" -ForegroundColor White
Write-Host "• Base de données partagée" -ForegroundColor White
Write-Host ""

Write-Host "6️⃣ COMPÉTENCES VALIDÉES" -ForegroundColor Green
Write-Host "✓ Concevoir une architecture SOA" -ForegroundColor White
Write-Host "✓ Développer services web RESTful et SOAP" -ForegroundColor White
Write-Host "✓ Gérer l'interopérabilité entre systèmes" -ForegroundColor White
Write-Host "✓ Déployer et conteneuriser des services" -ForegroundColor White
Write-Host ""

Write-Host "✅ PROJET RÉUSSI ET PRÊT POUR L'ÉVALUATION !" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Cyan
