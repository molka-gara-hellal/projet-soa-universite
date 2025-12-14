from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List, Optional
from datetime import datetime
import uvicorn

app = FastAPI(
    title="Grade Service API",
    description="Grade management service for University SOA",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# Modèles de données
class Grade(BaseModel):
    id: str
    student_id: str
    course_code: str
    grade: float
    exam_date: datetime
    professor: str
    comments: Optional[str] = None

class GradeCreate(BaseModel):
    student_id: str
    course_code: str
    grade: float
    professor: str
    comments: Optional[str] = None

# Base de données en mémoire
grades_db = []

@app.get("/")
async def root():
    return {
        "service": "grade-service",
        "version": "1.0.0",
        "description": "University Grade Management System",
        "endpoints": {
            "grades": "/api/grades",
            "student_grades": "/api/grades/student/{student_id}",
            "course_grades": "/api/grades/course/{course_code}",
            "health": "/api/health"
        }
    }

@app.get("/api/grades", response_model=List[Grade])
async def get_all_grades():
    """Get all grades"""
    return grades_db

@app.get("/api/grades/student/{student_id}", response_model=List[Grade])
async def get_student_grades(student_id: str):
    """Get grades for a specific student"""
    student_grades = [g for g in grades_db if g["student_id"] == student_id]
    if not student_grades:
        raise HTTPException(status_code=404, detail=f"No grades found for student {student_id}")
    return student_grades

@app.get("/api/grades/course/{course_code}", response_model=List[Grade])
async def get_course_grades(course_code: str):
    """Get all grades for a specific course"""
    course_grades = [g for g in grades_db if g["course_code"] == course_code]
    if not course_grades:
        raise HTTPException(status_code=404, detail=f"No grades found for course {course_code}")
    return course_grades

@app.post("/api/grades", response_model=Grade)
async def add_grade(grade: GradeCreate):
    """Add a new grade"""
    import uuid
    import datetime as dt
    
    new_grade = {
        "id": str(uuid.uuid4()),
        "student_id": grade.student_id,
        "course_code": grade.course_code,
        "grade": grade.grade,
        "exam_date": dt.datetime.now(),
        "professor": grade.professor,
        "comments": grade.comments
    }
    
    grades_db.append(new_grade)
    return new_grade

@app.get("/api/grades/average/student/{student_id}")
async def get_student_average(student_id: str):
    """Calculate average grade for a student"""
    student_grades = [g["grade"] for g in grades_db if g["student_id"] == student_id]
    
    if not student_grades:
        raise HTTPException(status_code=404, detail=f"No grades found for student {student_id}")
    
    average = sum(student_grades) / len(student_grades)
    
    return {
        "student_id": student_id,
        "average": round(average, 2),
        "grade_count": len(student_grades),
        "max_grade": max(student_grades),
        "min_grade": min(student_grades)
    }

@app.get("/api/health")
async def health_check():
    """Health check endpoint"""
    return {
        "status": "healthy",
        "service": "grade-service",
        "timestamp": datetime.now().isoformat(),
        "grades_count": len(grades_db)
    }

# Ajouter des données de test
if __name__ == "__main__":
    # Données de test initiales
    test_grades = [
        {
            "id": "1",
            "student_id": "S001",
            "course_code": "CS101",
            "grade": 15.5,
            "exam_date": datetime.now(),
            "professor": "Dr. Smith",
            "comments": "Excellent work"
        },
        {
            "id": "2",
            "student_id": "S001",
            "course_code": "CS201",
            "grade": 18.0,
            "exam_date": datetime.now(),
            "professor": "Dr. Johnson",
            "comments": "Outstanding performance"
        },
        {
            "id": "3",
            "student_id": "S002",
            "course_code": "CS101",
            "grade": 12.0,
            "exam_date": datetime.now(),
            "professor": "Dr. Smith",
            "comments": "Good effort"
        }
    ]
    
    grades_db.extend(test_grades)
    
    print("📊 Grade Service starting...")
    print(f"   Initial grades: {len(grades_db)}")
    print(f"   Documentation: http://localhost:8000/docs")
    
    uvicorn.run(app, host="0.0.0.0", port=8000)
