package com.universite;

import javax.jws.WebMethod;
import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;
import javax.jws.soap.SOAPBinding.Style;
import java.util.List;

@WebService
@SOAPBinding(style = Style.RPC)
public interface CourseService {
    
    @WebMethod
    Course getCourse(String id);
    
    @WebMethod
    List<Course> getAllCourses();
    
    @WebMethod
    String addCourse(String code, String title, String professor, int credits);
    
    @WebMethod
    String updateCourse(String id, String code, String title, String professor, int credits);
    
    @WebMethod
    String deleteCourse(String id);
}
