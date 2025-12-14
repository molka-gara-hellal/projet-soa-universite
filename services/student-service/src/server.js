const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

// Modèle Étudiant
const studentSchema = new mongoose.Schema({
  studentId: { type: String, required: true, unique: true },
  firstName: { type: String, required: true },
  lastName: { type: String, required: true },
  email: { type: String, required: true, unique: true },
  faculty: String,
  specialization: String,
  status: { type: String, default: "active" }
});

const Student = mongoose.model("Student", studentSchema);

// Routes
app.get("/api/students", async (req, res) => {
  try {
    const students = await Student.find();
    res.json({ 
      success: true, 
      count: students.length,
      data: students 
    });
  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

app.post("/api/students", async (req, res) => {
  try {
    const student = new Student(req.body);
    await student.save();
    res.status(201).json({ 
      success: true, 
      message: "Student created successfully",
      data: student 
    });
  } catch (err) {
    res.status(400).json({ success: false, error: err.message });
  }
});

app.get("/api/students/:id", async (req, res) => {
  try {
    const student = await Student.findById(req.params.id);
    if (!student) {
      return res.status(404).json({ success: false, error: "Student not found" });
    }
    res.json({ success: true, data: student });
  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

app.get("/api/health", (req, res) => {
  res.json({
    service: "student-service",
    status: "healthy",
    timestamp: new Date().toISOString(),
    version: "1.0.0"
  });
});

app.get("/", (req, res) => {
  res.json({
    message: "Student Service API - University Management System",
    version: "1.0.0",
    endpoints: [
      "GET    /api/students",
      "POST   /api/students",
      "GET    /api/students/:id",
      "GET    /api/health"
    ]
  });
});

// Connexion MongoDB
const MONGODB_URI = process.env.MONGODB_URI || "mongodb://mongodb-university:27017/students";
const PORT = process.env.PORT || 3000;

mongoose.connect(MONGODB_URI)
  .then(() => {
    console.log("✅ Connected to MongoDB");
    
    // Ajouter des données de test
    seedDatabase();
    
    app.listen(PORT, () => {
      console.log(`🚀 Student Service running on port ${PORT}`);
      console.log(`📚 Available endpoints:`);
      console.log(`   http://localhost:${PORT}/api/students`);
      console.log(`   http://localhost:${PORT}/api/health`);
    });
  })
  .catch(err => {
    console.error("❌ MongoDB connection error:", err);
    process.exit(1);
  });

// Ajouter des données de test
async function seedDatabase() {
  try {
    const count = await Student.countDocuments();
    if (count === 0) {
      await Student.create([
        {
          studentId: "S001",
          firstName: "Alice",
          lastName: "Smith",
          email: "alice.smith@univ.edu",
          faculty: "Computer Science",
          specialization: "Software Engineering"
        },
        {
          studentId: "S002",
          firstName: "Bob",
          lastName: "Johnson",
          email: "bob.johnson@univ.edu",
          faculty: "Mathematics",
          specialization: "Data Analysis"
        },
        {
          studentId: "S003",
          firstName: "Charlie",
          lastName: "Brown",
          email: "charlie.brown@univ.edu",
          faculty: "Physics",
          specialization: "Quantum Mechanics"
        }
      ]);
      console.log("✅ Test data added to database");
    }
  } catch (err) {
    console.error("❌ Error seeding database:", err);
  }
}
