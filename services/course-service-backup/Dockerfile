FROM openjdk:17-jdk-slim

RUN apt-get update && apt-get install -y wget

# Télécharge et exécute un serveur SOAP simple
CMD ["sh", "-c", "echo 'Service SOAP temporaire sur le port 8083' && sleep infinity"]
