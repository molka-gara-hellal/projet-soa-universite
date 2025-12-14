package com.universite;

import javax.xml.bind.annotation.XmlAccessType;
import javax.xml.bind.annotation.XmlAccessorType;
import javax.xml.bind.annotation.XmlRootElement;

@XmlRootElement
@XmlAccessorType(XmlAccessType.FIELD)
public class Course {
    private String id;
    private String code;
    private String title;
    private String professor;
    private int credits;
    
    public Course() {}
    
    public Course(String id, String code, String title, String professor, int credits) {
        this.id = id;
        this.code = code;
        this.title = title;
        this.professor = professor;
        this.credits = credits;
    }
    
    // Getters et Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getProfessor() { return professor; }
    public void setProfessor(String professor) { this.professor = professor; }
    
    public int getCredits() { return credits; }
    public void setCredits(int credits) { this.credits = credits; }
}
