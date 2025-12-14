package com.universite;

import javax.jws.WebService;
import java.util.*;

@WebService(endpointInterface = "com.universite.CourseService")
public class CourseServiceImpl implements CourseService {
    
    private Map<String, Course> courses = new HashMap<>();
    
    public CourseServiceImpl() {
        // Données d'exemple
        courses.put("1", new Course("1", "SOA001", "Architecture SOA", "Dr. Ghada Feki", 4));
        courses.put("2", new Course("2", "WEB002", "Services Web", "Prof. Amel Mdimagh", 3));
        courses.put("3", new Course("3", "DOCK003", "Docker & Conteneurs", "Prof. Dorra Kechrid", 3));
    }
    
    @Override
    public Course getCourse(String id) {
        return courses.get(id);
    }
    
    @Override
    public List<Course> getAllCourses() {
        return new ArrayList<>(courses.values());
    }
    
    @Override
    public String addCourse(String code, String title, String professor, int credits) {
        String id = UUID.randomUUID().toString();
        Course course = new Course(id, code, title, professor, credits);
        courses.put(id, course);
        return "Cours ajouté avec ID: " + id;
    }
    
    @Override
    public String updateCourse(String id, String code, String title, String professor, int credits) {
        if (courses.containsKey(id)) {
            Course course = new Course(id, code, title, professor, credits);
            courses.put(id, course);
            return "Cours mis à jour avec succès";
        }
        return "Cours non trouvé";
    }
    
    @Override
    public String deleteCourse(String id) {
        if (courses.containsKey(id)) {
            courses.remove(id);
            return "Cours supprimé avec succès";
        }
        return "Cours non trouvé";
    }
}
