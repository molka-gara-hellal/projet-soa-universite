# Dockerfile pour service SOAP Java JAX-WS
FROM maven:3.8.6-openjdk-17 AS build

WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline

COPY src ./src
RUN mvn clean package

FROM openjdk:17-jdk-slim
WORKDIR /app
COPY --from=build /app/target/*.war app.war

# Exposition du port
EXPOSE 8083

# Commande corrigée - utilisation de l'endpoint publisher
CMD ["java", "-cp", "app.war", "com.sun.xml.ws.transport.http.server.Endpoint", "-p", "8083", "-wsdl", "-r", "/courseService"]
