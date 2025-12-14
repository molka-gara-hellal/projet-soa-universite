# Course Service SOAP

Service SOAP pour la gestion des cours universitaires.

## Description
Ce service expose des opérations SOAP pour:
- Gérer les cours (CRUD)
- Consulter les emplois du temps
- Rechercher des cours par professeur

## Technologies
- Java 11
- JAX-WS
- Apache Tomcat
- Docker

## URLs
- Service SOAP: http://localhost:8083/courseService
- WSDL: http://localhost:8083/courseService?wsdl

## Endpoints SOAP
- `addCourse` : Ajouter un nouveau cours
- `getCourse` : Récupérer un cours par ID
- `getAllCourses` : Lister tous les cours
- `updateCourse` : Mettre à jour un cours
- `deleteCourse` : Supprimer un cours
- `getCourseSchedule` : Obtenir l'emploi du temps d'un cours
- `getCoursesByProfessor` : Lister les cours d'un professeur

## Déploiement
### Avec Maven
```bash
mvn clean package
java -cp target/classes com.universite.soa.MainApplication
docker build -t course-service .
docker run -p 8083:8080 course-service
