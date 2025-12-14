const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");
require("dotenv").config();

const studentRoutes = require("./routes/studentRoutes");

const app = express();
const PORT = process.env.PORT || 8082;

// Middleware
app.use(cors());
app.use(express.json());

// Routes
app.use("/api/students", studentRoutes);

// Root route
app.get("/", (req, res) => {
  res.json({
    message: "Student Service is running",
    endpoints: {
      getStudents: "GET /api/students",
      getStudent: "GET /api/students/:id",
      createStudent: "POST /api/students",
      updateStudent: "PUT /api/students/:id",
      deleteStudent: "DELETE /api/students/:id",
    },
  });
});

// Health check
app.get("/health", (req, res) => {
  res.json({ status: "OK", service: "student-service", timestamp: new Date() });
});

// MongoDB connection
mongoose
  .connect("mongodb://localhost:27017/students")
  .then(() => {
    console.log("Connected to MongoDB");
    app.listen(PORT, () => {
      console.log(`Student Service running on port ${PORT}`);
      console.log(`API available at http://localhost:${PORT}/api/students`);
    });
  })
  .catch((err) => console.error("MongoDB connection error:", err));
