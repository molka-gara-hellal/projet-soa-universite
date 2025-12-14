package com.universite;

import javax.xml.ws.Endpoint;

public class SimpleSOAPServer {
    public static void main(String[] args) {
        System.out.println("=== Service SOAP CourseService ===");
        String address = "http://0.0.0.0:8083/courseService";
        Endpoint endpoint = Endpoint.publish(address, new CourseServiceImpl());
        System.out.println("✅ Service démarré avec succès!");
        System.out.println("📍 URL: " + address);
        System.out.println("📄 WSDL: " + address + "?wsdl");
        System.out.println("En attente de requêtes...");
    }
}
