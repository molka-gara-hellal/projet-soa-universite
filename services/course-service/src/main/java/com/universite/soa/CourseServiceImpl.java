package com.universite.soa;

import javax.jws.WebService;
import java.util.*;
import java.util.concurrent.atomic.AtomicInteger;

@WebService(
    serviceName = "CourseService",
    portName = "CourseServicePort",
    targetNamespace = "http://soa.universite.com/",
    endpointInterface = "com.universite.soa.CourseService"
)
public class CourseServiceImpl implements CourseService {
    
    private Map<Integer, Course> courses = new HashMap<>();
    private AtomicInteger idCounter = new AtomicInteger(1);
    
    public CourseServiceImpl() {
        // Donn?es d'exemple
        initializeSampleData();
    }
    
    private void initializeSampleData() {
        addCourse(new Course(0, "GL301", "Architecture SOA", 
            "Architecture orient?e services et Web Services", 
            "Ghada Feki", 4, "Lundi 8h-10h, Mercredi 14h-16h"));
        
        addCourse(new Course(0, "GL302", "D?veloppement Web Avanc?", 
            "Frameworks modernes et APIs REST", 
            "Amel Mdimagh", 3, "Mardi 10h-12h, Jeudi 8h-10h"));
        
        addCourse(new Course(0, "GL303", "Base de Donn?es NoSQL", 
            "MongoDB, Redis et Cassandra", 
            "Dorra Kechrid", 3, "Lundi 14h-16h, Vendredi 10h-12h"));
    }
    
    @Override
    public int addCourse(Course course) {
        int newId = idCounter.getAndIncrement();
        course.setId(newId);
        courses.put(newId, course);
        System.out.println("Cours ajout?: " + course.getTitle() + " (ID: " + newId + ")");
        return newId;
    }
    
    @Override
    public Course getCourse(int courseId) {
        return courses.get(courseId);
    }
    
    @Override
    public List<Course> getAllCourses() {
        return new ArrayList<>(courses.values());
    }
    
    @Override
    public boolean updateCourse(Course course) {
        if (courses.containsKey(course.getId())) {
            courses.put(course.getId(), course);
            System.out.println("Cours mis ? jour: " + course.getTitle());
            return true;
        }
        return false;
    }
    
    @Override
    public boolean deleteCourse(int courseId) {
        Course removed = courses.remove(courseId);
        if (removed != null) {
            System.out.println("Cours supprim?: ID " + courseId);
            return true;
        }
        return false;
    }
    
    @Override
    public String getCourseSchedule(String courseCode) {
        for (Course course : courses.values()) {
            if (course.getCode().equalsIgnoreCase(courseCode)) {
                return course.getSchedule();
            }
        }
        return "Cours non trouv?";
    }
    
    @Override
    public List<Course> getCoursesByProfessor(String professorName) {
        List<Course> result = new ArrayList<>();
        for (Course course : courses.values()) {
            if (course.getProfessor().equalsIgnoreCase(professorName)) {
                result.add(course);
            }
        }
        return result;
    }
}

