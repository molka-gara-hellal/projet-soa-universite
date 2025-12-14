package com.universite;

import javax.xml.ws.Endpoint;

public class MainApplication {
    public static void main(String[] args) {
        try {
            System.out.println("=== DÉMARRAGE SERVICE SOAP ===");
            String url = "http://0.0.0.0:8083/courseService";
            System.out.println("URL: " + url);
            
            // Crée l'endpoint
            Endpoint endpoint = Endpoint.publish(url, new CourseServiceImpl());
            
            System.out.println("✅ Service SOAP démarré avec succès!");
            System.out.println("📄 WSDL disponible à: " + url + "?wsdl");
            System.out.println("En attente de requêtes...");
            
            // Garde le service en cours d'exécution
            Thread.sleep(Long.MAX_VALUE);
            
        } catch (Exception e) {
            System.err.println("❌ Erreur: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
