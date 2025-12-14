const express = require('express');
const jwt = require('jsonwebtoken');
const cors = require('cors');

// Configuration
const config = {
    port: 8085,
    host: '0.0.0.0',
    secretKey: 'soa_university_secret_2024'
};

// Initialiser l'application
const app = express();

// Middleware
app.use(cors({
    origin: '*',
    methods: ['GET', 'POST', 'PUT', 'DELETE'],
    allowedHeaders: ['Content-Type', 'Authorization']
}));

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Logger middleware
app.use((req, res, next) => {
    const timestamp = new Date().toISOString();
    console.log(`[${timestamp}] ${req.method} ${req.url}`);
    next();
});

// Routes
app.get('/api/auth/health', (req, res) => {
    res.status(200).json({
        status: 'UP',
        service: 'auth-service',
        timestamp: new Date().toISOString(),
        environment: process.env.NODE_ENV || 'development'
    });
});

app.post('/api/auth/login', (req, res) => {
    try {
        const { username, password } = req.body;
        
        console.log(`Login attempt for user: ${username}`);
        
        if (!username || !password) {
            return res.status(400).json({
                success: false,
                error: 'Username and password are required'
            });
        }
        
        // Simple authentication logic
        if (username === 'admin' && password === 'admin123') {
            const payload = {
                userId: 'user_001',
                username: username,
                role: 'ADMIN',
                iat: Date.now()
            };
            
            const token = jwt.sign(payload, config.secretKey, { expiresIn: '24h' });
            
            console.log(`Login successful for user: ${username}`);
            
            return res.status(200).json({
                success: true,
                message: 'Authentication successful',
                token: token,
                user: {
                    id: payload.userId,
                    username: payload.username,
                    role: payload.role
                }
            });
        }
        
        console.log(`Login failed for user: ${username}`);
        return res.status(401).json({
            success: false,
            error: 'Invalid credentials'
        });
        
    } catch (error) {
        console.error('Login error:', error);
        return res.status(500).json({
            success: false,
            error: 'Internal server error'
        });
    }
});

// Default route
app.get('/', (req, res) => {
    res.status(200).json({
        message: 'Auth Service API',
        version: '1.0.0',
        endpoints: {
            health: 'GET /api/auth/health',
            login: 'POST /api/auth/login',
            register: 'POST /api/auth/register',
            validate: 'GET /api/auth/validate'
        },
        documentation: 'See API docs for more information'
    });
});

// 404 handler
app.use((req, res) => {
    res.status(404).json({
        success: false,
        error: 'Endpoint not found'
    });
});

// Error handler
app.use((err, req, res, next) => {
    console.error('Server error:', err);
    res.status(500).json({
        success: false,
        error: 'Internal server error',
        message: err.message
    });
});

// Start server
const server = app.listen(config.port, config.host, () => {
    const address = server.address();
    console.log('='.repeat(50));
    console.log(`✅ Auth Service started successfully!`);
    console.log(`📡 Listening on: ${address.address}:${address.port}`);
    console.log(`🌐 Network URL: http://${config.host}:${config.port}`);
    console.log(`🏠 Local URL: http://localhost:${config.port}`);
    console.log(`🔧 Environment: ${process.env.NODE_ENV || 'development'}`);
    console.log('='.repeat(50));
    
    // Test URL
    console.log(`\n🔑 Test login command:`);
    console.log(`curl -X POST http://localhost:${config.port}/api/auth/login \\`);
    console.log(`  -H "Content-Type: application/json" \\`);
    console.log(`  -d '{"username":"admin","password":"admin123"}'`);
    console.log('='.repeat(50));
});

// Graceful shutdown
process.on('SIGINT', () => {
    console.log('\n🛑 Shutting down server...');
    server.close(() => {
        console.log('✅ Server closed');
        process.exit(0);
    });
});

process.on('SIGTERM', () => {
    console.log('\n🛑 Received SIGTERM, shutting down...');
    server.close(() => {
        console.log('✅ Server closed');
        process.exit(0);
    });
});

// Handle uncaught exceptions
process.on('uncaughtException', (err) => {
    console.error('💥 Uncaught Exception:', err);
    server.close(() => {
        process.exit(1);
    });
});
