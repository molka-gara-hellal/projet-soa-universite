package com.universite.soa;

import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlType;

@XmlRootElement(name = "course")
@XmlType(propOrder = {"id", "code", "title", "description", "professor", "credits", "schedule"})
public class Course {
    private int id;
    private String code;
    private String title;
    private String description;
    private String professor;
    private int credits;
    private String schedule; // Format: "Lundi 10h-12h, Mercredi 14h-16h"
    
    public Course() {}
    
    public Course(int id, String code, String title, String description, 
                  String professor, int credits, String schedule) {
        this.id = id;
        this.code = code;
        this.title = title;
        this.description = description;
        this.professor = professor;
        this.credits = credits;
        this.schedule = schedule;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getProfessor() { return professor; }
    public void setProfessor(String professor) { this.professor = professor; }
    
    public int getCredits() { return credits; }
    public void setCredits(int credits) { this.credits = credits; }
    
    public String getSchedule() { return schedule; }
    public void setSchedule(String schedule) { this.schedule = schedule; }
}

