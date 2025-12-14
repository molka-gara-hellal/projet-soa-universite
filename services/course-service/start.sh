#!/bin/bash
echo "=== Service SOAP Course Service ==="
echo "Compilation..."
mvn clean compile

echo "Démarrage du service..."
java -cp target/classes com.universite.MainApplication
