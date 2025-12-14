# Utilise une image avec Maven pré-installé
FROM maven:3.8.7-eclipse-temurin-17 AS build

# Crée le répertoire de travail
WORKDIR /app

# Copie les fichiers source
COPY pom.xml .
COPY src ./src

# Compile et package l'application
RUN mvn clean package -DskipTests

# Deuxième étape : image d'exécution
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copie le fichier WAR depuis l'étape de build
COPY --from=build /app/target/course-service.war .

# Expose le port
EXPOSE 8083

# Commande d'exécution
CMD ["java", "-cp", "course-service.war", "com.universite.MainApplication"]
