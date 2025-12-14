# 📋 PROJET SOA - ARCHITECTURE MICROSERVICES

## 🎯 OBJECTIF
Développer une architecture SOA complète pour la gestion universitaire.

## 🏗️ SERVICES IMPLÉMENTÉS

### 🔐 Auth Service (Port 8081)
- Authentification JWT
- Gestion des utilisateurs
- Endpoints: /api/auth/login, /api/auth/health

### 👨‍🎓 Student Service (Port 3000)
- Gestion des étudiants
- CRUD complet
- Connecté à MongoDB

### 📊 Grade Service (Port 8000)
- Gestion des notes
- Service Python/FastAPI
- Swagger UI

### 📚 Course Service (Port 8083)
- Service SOAP Java
- WSDL disponible

## 🐳 ARCHITECTURE DOCKER
- 5 conteneurs
- Réseau personnalisé: soa-network
- MongoDB persistant

## 🚀 DÉMARRAGE RAPIDE
```bash
docker-compose -f docker/docker-compose.yml up -d
