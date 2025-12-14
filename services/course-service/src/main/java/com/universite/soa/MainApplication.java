package com.universite.soa;

import javax.xml.ws.Endpoint;

public class MainApplication {
    public static void main(String[] args) {
        String url = "http://localhost:8083/courseService";
        
        System.out.println("========================================");
        System.out.println("Course Service SOAP - D?marrage...");
        System.out.println("URL du service: " + url);
        System.out.println("WSDL disponible ?: " + url + "?wsdl");
        System.out.println("========================================");
        
        // Publier le service
        Endpoint.publish(url, new CourseServiceImpl());
        
        System.out.println("Service SOAP d?marr? avec succ?s !");
        System.out.println("Appuyez sur Ctrl+C pour arr?ter...");
        
        // Garder l'application en cours d'ex?cution
        try {
            Thread.sleep(Long.MAX_VALUE);
        } catch (InterruptedException e) {
            System.out.println("Service arr?t?.");
        }
    }
}

