from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List, Optional
from datetime import datetime

app = FastAPI(title="Grade Service", version="1.0.0")

# Data storage
grades_db = []
next_id = 1

# Models
class Grade(BaseModel):
    student_id: str
    course_id: str
    grade: float
    coefficient: float = 1.0

# Endpoints
@app.get("/")
def root():
    return {"service": "Grade Service", "status": "running"}

@app.get("/health")
def health():
    return {"status": "healthy", "service": "Grade Service", "timestamp": datetime.now().isoformat()}

@app.get("/grades")
def get_grades(student_id: Optional[str] = None):
    if student_id:
        return [g for g in grades_db if g["student_id"] == student_id]
    return grades_db

@app.post("/grades")
def create_grade(grade: Grade):
    global next_id
    grade_dict = grade.dict()
    grade_dict["id"] = next_id
    grade_dict["created_at"] = datetime.now()
    grades_db.append(grade_dict)
    next_id += 1
    return {"message": "Grade created", "id": grade_dict["id"]}

@app.get("/students/{student_id}/average")
def get_average(student_id: str):
    student_grades = [g for g in grades_db if g["student_id"] == student_id]
    if not student_grades:
        raise HTTPException(status_code=404, detail="No grades found")
    
    total = sum(g["grade"] * g["coefficient"] for g in student_grades)
    total_coeff = sum(g["coefficient"] for g in student_grades)
    average = total / total_coeff if total_coeff > 0 else 0
    
    return {"student_id": student_id, "average": round(average, 2), "count": len(student_grades)}
