const express = require('express');
const app = express();
const PORT = 3000;

app.use(express.json());

app.get('/students', (req, res) => {
    res.json([
        { id: 1, name: 'John Doe', age: 20, major: 'Computer Science' },
        { id: 2, name: 'Jane Smith', age: 21, major: 'Mathematics' }
    ]);
});

app.get('/students/:id', (req, res) => {
    res.json({ 
        id: parseInt(req.params.id), 
        name: 'Student ' + req.params.id,
        age: 20,
        major: 'Engineering'
    });
});

app.get('/health', (req, res) => {
    res.json({ 
        status: 'UP', 
        service: 'student-service',
        timestamp: new Date().toISOString()
    });
});

app.get('/', (req, res) => {
    res.json({
        service: 'Student Service',
        version: '1.0.0',
        endpoints: [
            'GET /students',
            'GET /students/:id',
            'GET /health'
        ]
    });
});

app.listen(PORT, '0.0.0.0', () => {
    console.log(`✅ Student Service démarré sur le port ${PORT}`);
});
