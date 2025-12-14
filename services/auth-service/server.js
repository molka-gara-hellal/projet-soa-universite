const express = require("express");
const jwt = require("jsonwebtoken");
const cors = require("cors");

const app = express();
const PORT = 8085;
const SECRET_KEY = "soa_university_secret_2024";

app.use(cors());
app.use(express.json());

// Health check
app.get("/api/auth/health", (req, res) => {
    res.json({ 
        status: "UP", 
        service: "auth-service",
        timestamp: new Date().toISOString()
    });
});

// Login - version simplifiée qui fonctionne
app.post("/api/auth/login", (req, res) => {
    console.log("Login attempt:", req.body);
    
    const { username, password } = req.body;
    
    // Vérification simple
    if (username === "admin" && password === "admin123") {
        // Créer un payload JWT
        const payload = {
            userId: "user_001",
            username: username,
            role: "ADMIN",
            iat: Date.now()
        };
        
        // Générer le token
        const token = jwt.sign(payload, SECRET_KEY, { expiresIn: "24h" });
        
        // Réponse COMPLÈTE avec toutes les propriétés
        res.json({
            success: true,
            token: token,
            role: "ADMIN",
            userId: "user_001",
            message: "Authentification réussie"
        });
    } else {
        res.status(401).json({
            success: false,
            error: "Identifiants invalides"
        });
    }
});

// Register
app.post("/api/auth/register", (req, res) => {
    res.json({
        success: true,
        message: "Utilisateur créé avec succès",
        userId: "user_" + Date.now()
    });
});

// Validate token - endpoint corrigé
app.get("/api/auth/validate", (req, res) => {
    try {
        const authHeader = req.headers.authorization;
        
        if (!authHeader || !authHeader.startsWith("Bearer ")) {
            return res.status(401).json({
                valid: false,
                message: "Token manquant"
            });
        }
        
        const token = authHeader.substring(7); // "Bearer ".length
        
        // Vérifier le token
        const decoded = jwt.verify(token, SECRET_KEY);
        
        res.json({
            valid: true,
            message: "Token valide",
            user: decoded
        });
    } catch (error) {
        res.status(401).json({
            valid: false,
            message: "Token invalide: " + error.message
        });
    }
});

// Route racine
app.get("/", (req, res) => {
    res.json({
        service: "Auth Service",
        version: "1.0.0",
        endpoints: [
            "GET    /api/auth/health",
            "POST   /api/auth/login",
            "POST   /api/auth/register",
            "GET    /api/auth/validate"
        ]
    });
});

// Démarrer le serveur
app.listen(PORT, "0.0.0.0", () => {
    console.log(`✅ Auth Service démarré sur le port ${PORT}`);
    console.log(`📡 Endpoints:`);
    console.log(`   http://localhost:${PORT}/api/auth/health`);
    console.log(`   http://localhost:${PORT}/api/auth/login`);
    console.log(`   http://localhost:${PORT}/api/auth/validate`);
});
