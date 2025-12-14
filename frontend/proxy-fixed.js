// proxy-fixed.js - Version CORRIGÉE
const express = require('express');
const cors = require('cors');
const { createProxyMiddleware } = require('http-proxy-middleware');

const app = express();

// CORS complet
app.use(cors({
    origin: 'http://localhost:3000',
    credentials: true,
    methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS']
}));

// Middleware de logging
app.use((req, res, next) => {
    console.log(`${new Date().toLocaleTimeString()} ${req.method} ${req.url}`);
    next();
});

// Route de test SIMPLE
app.get('/test', (req, res) => {
    res.json({
        message: '✅ Proxy CORS fonctionnel',
        services: {
            students: '/api/students',
            course: '/api/soap',
            billing: '/api/billing'
        }
    });
});

// Configuration des proxies - SANS ÉTOILE dans le pattern
app.use('/api/students', createProxyMiddleware({
    target: 'http://localhost:13001',
    changeOrigin: true,
    pathRewrite: { '^/api/students': '/api/students' },
    logLevel: 'debug'
}));

app.use('/api/soap', createProxyMiddleware({
    target: 'http://localhost:18083',
    changeOrigin: true,
    pathRewrite: { '^/api/soap': '/' }
}));

app.use('/api/billing', createProxyMiddleware({
    target: 'http://localhost:18082',
    changeOrigin: true,
    pathRewrite: { '^/api/billing': '/' }
}));

app.use('/api/auth', createProxyMiddleware({
    target: 'http://localhost:18085',
    changeOrigin: true,
    pathRewrite: { '^/api/auth': '/health' }
}));

// Démarrer
const PORT = 3001;
app.listen(PORT, () => {
    console.log(`🚀 Proxy CORS démarré sur http://localhost:${PORT}`);
    console.log(`📡 Test: http://localhost:${PORT}/test`);
    console.log(`🎯 Student API: http://localhost:${PORT}/api/students`);
    console.log(`📚 Course WSDL: http://localhost:${PORT}/api/soap?wsdl`);
});