const express = require('express');
const { createProxyMiddleware } = require('http-proxy-middleware');
const cors = require('cors');

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// Route racine
app.get('/', (req, res) => {
  res.json({
    message: 'API Gateway - Université SOA',
    version: '1.0.0',
    services: [
      { name: 'auth-service', url: '/api/auth' },
      { name: 'student-service', url: '/api/students' },
      { name: 'course-service', url: '/api/courses' },
      { name: 'grade-service', url: '/api/grades' },
      { name: 'billing-service', url: '/api/billing' }
    ]
  });
});

// Health check
app.get('/health', (req, res) => {
  res.json({
    status: 'healthy',
    service: 'api-gateway',
    timestamp: new Date().toISOString()
  });
});

// Proxy configuration
const services = {
  '/api/auth': 'http://auth-service:8085',
  '/api/students': 'http://student-service:3001',
  '/api/courses': 'http://course-service:5000',
  '/api/grades': 'http://grade-service:8000',
  '/api/billing': 'http://billing-service:80'
};

// Setup proxies
Object.keys(services).forEach(path => {
  app.use(path, createProxyMiddleware({
    target: services[path],
    changeOrigin: true,
    pathRewrite: {
      [^]: ''
    },
    onProxyReq: (proxyReq, req, res) => {
      console.log(\[Gateway] \ \ -> \\);
    }
  }));
});

const PORT = process.env.PORT || 8080;
app.listen(PORT, () => {
  console.log(\API Gateway démarré sur le port \\);
  console.log('Services disponibles:');
  Object.keys(services).forEach(path => {
    console.log(\  - \: \\);
  });
});
