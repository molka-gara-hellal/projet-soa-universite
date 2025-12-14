const express = require('express');
const cors = require('cors');

const app = express();
const PORT = 8080;  # Port interne reste 8080

app.use(cors());
app.use(express.json());

// Health endpoint
app.get('/health', (req, res) => {
    res.json({
        status: 'healthy',
        service: 'API Gateway',
        timestamp: new Date().toISOString(),
        external_port: 8090,
        internal_port: PORT,
        routes: ['/api/auth', '/api/students', '/api/grades', '/api/courses', '/api/billing']
    });
});

// Simple route handlers
app.use('/api/auth', (req, res, next) => {
    res.json({
        service: 'Auth Service',
        internal: 'auth-service:8085',
        external: 'localhost:8091',
        message: 'Route vers le service d\'authentification'
    });
});

app.use('/api/students', (req, res, next) => {
    res.json({
        service: 'Student Service', 
        internal: 'student-service:3001',
        external: 'localhost:3001',
        message: 'Route vers le service des étudiants'
    });
});

app.use('/api/grades', (req, res, next) => {
    res.json({
        service: 'Grade Service',
        internal: 'grade-service:8000',
        external: 'localhost:8000',
        message: 'Route vers le service des notes'
    });
});

app.use('/api/courses', (req, res, next) => {
    res.json({
        service: 'Course Service',
        internal: 'course-service:8083',
        external: 'localhost:8083',
        type: 'SOAP',
        wsdl: 'http://localhost:8083/?wsdl',
        message: 'Route vers le service des cours (SOAP)'
    });
});

app.use('/api/billing', (req, res, next) => {
    res.json({
        service: 'Billing Service',
        internal: 'billing-service:8082',
        external: 'localhost:8082',
        type: 'SOAP',
        wsdl: 'http://localhost:8082/BillingService.asmx?wsdl',
        message: 'Route vers le service de facturation (SOAP)'
    });
});

// Root endpoint
app.get('/', (req, res) => {
    res.json({
        message: 'SOA Université - API Gateway',
        version: '1.0.0',
        date: '15/12/2024',
        architecture: 'Microservices avec Docker',
        external_access: 'http://localhost:8090',
        services: {
            auth: { type: 'REST', internal: 8085, external: 8091, url: '/api/auth' },
            students: { type: 'REST', internal: 3001, external: 3001, url: '/api/students' },
            grades: { type: 'REST', internal: 8000, external: 8000, url: '/api/grades' },
            courses: { type: 'SOAP', internal: 8083, external: 8083, url: '/api/courses' },
            billing: { type: 'SOAP', internal: 8082, external: 8082, url: '/api/billing' }
        },
        health: '/health',
        note: 'Port externe 8090 (interne 8080) pour éviter conflits'
    });
});

app.listen(PORT, () => {
    console.log(\✅ API Gateway démarré sur le port interne \\);
    console.log(\   Accessible externe sur le port 8090\);
    console.log('Routes configurées:');
    console.log('  /api/auth     -> Auth Service (8091)');
    console.log('  /api/students -> Student Service (3001)');
    console.log('  /api/grades   -> Grade Service (8000)');
    console.log('  /api/courses  -> Course Service (8083) SOAP');
    console.log('  /api/billing  -> Billing Service (8082) SOAP');
});
