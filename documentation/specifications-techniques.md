# Spécifications Techniques

## Architecture
- **API Gateway** : Spring Cloud Gateway (port 8080)
- **Service Discovery** : Intégré dans l'API Gateway
- **Communication** : REST et SOAP
- **Sécurité** : JWT (JSON Web Tokens)
## Technologies par Service
| Service | Technologie | Port | Type | Base de données |
|---------|-------------|------|------|-----------------|
| Authentification | Spring Boot | 8081 | REST | MySQL |
| Étudiants | Node.js/Express | 3000 | REST | MongoDB |
| Cours | Java/JAX-WS | 8083 | SOAP | Mémoire |
| Notes | Python/FastAPI | 8000 | REST | Mémoire |
| Facturation | .NET Core | 8082 | SOAP | Mémoire |
| API Gateway | Spring Cloud | 8080 | Gateway | - |

## Points d'entrée
- API Gateway : http://localhost:8080
- Documentation REST : http://localhost:8000/docs
- WSDL Cours : http://localhost:8083/course?wsdl
- WSDL Facturation : http://localhost:8082/BillingService?wsdl
- Docker & Docker Compose
- Java 17+
- Node.js 18+
- Python 3.11+
- .NET Core 7.0+
