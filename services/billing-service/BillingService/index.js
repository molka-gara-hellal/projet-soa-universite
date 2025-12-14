const express = require('express');
const cors = require('cors');
const { createProxyMiddleware } = require('http-proxy-middleware');

const app = express();
const PORT = 8080;

app.use(cors());
app.use(express.json());

// Health check
app.get('/health', (req, res) => {
    res.json({
        status: 'healthy',
        service: 'API Gateway',
        timestamp: new Date().toISOString(),
        routes: [
            '/api/auth',
            '/api/students', 
            '/api/grades',
            '/api/courses',
            '/api/billing'
        ]
    });
});

// Proxy configuration for all services
app.use('/api/auth', createProxyMiddleware({
    target: 'http://auth-service:8085',
    changeOrigin: true,
    pathRewrite: { '^/api/auth': '/api/auth' }
}));

app.use('/api/students', createProxyMiddleware({
    target: 'http://student-service:3001',
    changeOrigin: true,
    pathRewrite: { '^/api/students': '/students' }
}));

app.use('/api/grades', createProxyMiddleware({
    target: 'http://grade-service:8000',
    changeOrigin: true,
    pathRewrite: { '^/api/grades': '/' }
}));

app.use('/api/courses', createProxyMiddleware({
    target: 'http://course-service:8083',
    changeOrigin: true,
    pathRewrite: { '^/api/courses': '/' }
}));

app.use('/api/billing', createProxyMiddleware({
    target: 'http://billing-service:8082',
    changeOrigin: true,
    pathRewrite: { '^/api/billing': '/' }
}));

// Root endpoint
app.get('/', (req, res) => {
    res.json({
        message: 'API Gateway - SOA Université',
        version: '1.0.0',
        date: '15/12/2024',
        endpoints: {
            auth: '/api/auth',
            students: '/api/students',
            grades: '/api/grades', 
            courses: '/api/courses',
            billing: '/api/billing',
            health: '/health'
        }
    });
});

app.listen(PORT, () => {
    console.log(\API Gateway running on port \\);
});
