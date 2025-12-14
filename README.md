# 🏫 Projet SOA Université - Architecture Microservices

![Architecture SOA](https://img.shields.io/badge/Architecture-SOA-blue)
![Microservices](https://img.shields.io/badge/Style-Microservices-green)
![Docker](https://img.shields.io/badge/Container-Docker-orange)

## 📋 Présentation du Projet
Architecture SOA complète pour une université avec 6 services microservices implémentés en différentes technologies.

## 🏗️ Architecture

### Services Implémentés
| Service | Technologie | Type | Port | Statut |
|---------|-------------|------|------|--------|
| Student Service | Node.js/Express | REST | 13001 | ✅ |
| Course Service | Python/Flask | SOAP | 18083 | ✅ |
| Billing Service | .NET Core | SOAP | 18082 | ✅ |
| Auth Service | Spring Boot | REST | 18085 | ✅ |
| Grade Service | FastAPI | REST | 18000 | ✅ |
| API Gateway | Spring Cloud | Gateway | 18081 | ⚠️ |
| Frontend | HTML/JS/CSS | UI | 3000 | ✅ |
| Proxy CORS | Node.js | Proxy | 3001 | ✅ |

## 🚀 Démarrage Rapide

### Prérequis
- Docker Desktop
- Docker Compose
- Git

### Installation
\\\ash
# 1. Cloner le dépôt
git clone https://github.com/molka-gara-hellal/projet-soa-universite.git
cd projet-soa-universite

# 2. Démarrer tous les services
cd docker
docker-compose up -d

# 3. Vérifier l'état
docker-compose ps
\\\

### Accès aux Services
- Frontend: http://localhost:3000
- Student API: http://localhost:13001/api/students
- Course WSDL: http://localhost:18083/?wsdl
- Billing Service: http://localhost:18082/
- Proxy CORS: http://localhost:3001/test

## 🛠️ Technologies Utilisées

### Backend Services
- **Node.js** (Student Service, Proxy)
- **Python** (Course Service - SOAP)
- **.NET Core** (Billing Service - SOAP)
- **Spring Boot** (Auth Service, API Gateway)
- **FastAPI** (Grade Service)

### Infrastructure
- **Docker** & **Docker Compose**
- **MySQL** & **PostgreSQL**
- **Nginx** (Proxy)
- **Git** (Version Control)

## 📂 Structure du Projet
\\\
projet-soa-universite/
├── docker/
│   └── docker-compose.yml
├── services/
│   ├── student-service/      # Node.js
│   ├── course-service/       # Python SOAP
│   ├── billing-service/      # .NET Core
│   ├── auth-service/         # Spring Boot
│   ├── grade-service/        # FastAPI
│   └── api-gateway/          # Spring Cloud
├── frontend/
│   ├── index.html
│   ├── server.js
│   └── proxy-fixed.js
├── documentation/
├── presentations/
└── README.md
\\\

## 🧪 Tests
\\\powershell
# Script de test PowerShell inclus
cd docker
.\test-services.ps1
\\\

## 👥 Équipe
- **Molka Gara Hellal** - Développeuse Full Stack
- Université: Génie Logiciel et Systèmes d'Information
- Année: 3ème année

## 📝 Licence
Ce projet est développé dans le cadre académique de l'Université.

## 🔗 Liens
- [Documentation Technique](./documentation/)
- [Présentation](./presentations/)
- [Démonstration Vidéo](./presentations/demo-video.mp4)

---
*Projet réalisé pour le cours d'Architecture SOA et Services Web - Décembre 2024*
