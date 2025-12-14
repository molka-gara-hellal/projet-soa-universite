// proxy.js - Version SIMPLIFIÉE et GARANTIE
const express = require('express');
const cors = require('cors');
const httpProxy = require('http-proxy');

const app = express();

// 1. Activer CORS pour TOUTES les origines
app.use(cors({
    origin: '*',  // Permet tout
    methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
    allowedHeaders: ['Content-Type', 'Authorization']
}));

// 2. Créer le proxy
const proxy = httpProxy.createProxyServer({
    changeOrigin: true,
    timeout: 5000
});

// 3. Middleware pour logger les requêtes
app.use((req, res, next) => {
    console.log(`[${new Date().toISOString()}] ${req.method} ${req.url}`);
    next();
});

// 4. Route de test SIMPLE
app.get('/test', (req, res) => {
    res.json({ 
        status: 'OK', 
        message: 'Proxy CORS fonctionnel',
        timestamp: new Date().toISOString()
    });
});

// 5. Proxy pour Student Service
app.all('/api/students*', (req, res) => {
    console.log('Proxying to Student Service...');
    proxy.web(req, res, { target: 'http://localhost:13001' });
});

// 6. Proxy pour Course Service
app.all('/api/soap*', (req, res) => {
    console.log('Proxying to Course Service...');
    proxy.web(req, res, { target: 'http://localhost:18083' });
});

// 7. Proxy pour Billing Service
app.all('/api/billing*', (req, res) => {
    console.log('Proxying to Billing Service...');
    proxy.web(req, res, { target: 'http://localhost:18082' });
});

// 8. Proxy pour Auth Service
app.all('/api/auth*', (req, res) => {
    console.log('Proxying to Auth Service...');
    proxy.web(req, res, { target: 'http://localhost:18085' });
});

// 9. Proxy pour Grade Service
app.all('/api/grades*', (req, res) => {
    console.log('Proxying to Grade Service...');
    proxy.web(req, res, { target: 'http://localhost:18000' });
});

// 10. Gestion des erreurs du proxy
proxy.on('error', (err, req, res) => {
    console.error('Proxy Error:', err.message);
    res.status(500).json({ 
        error: 'Proxy error', 
        message: err.message,
        suggestion: 'Le service cible est peut-être arrêté'
    });
});

// 11. Démarrer le serveur
const PORT = 3001;
app.listen(PORT, () => {
    console.log(`✅ Proxy CORS démarré sur http://localhost:${PORT}`);
    console.log(`📡 Test: curl http://localhost:${PORT}/test`);
    console.log(`🎯 Student API: curl http://localhost:${PORT}/api/students`);
});