package com.universite.soa;

import javax.jws.WebMethod;
import javax.jws.WebParam;
import javax.jws.WebResult;
import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;
import javax.xml.bind.annotation.XmlElement;
import java.util.List;

@WebService(name = "CourseService")
@SOAPBinding(style = SOAPBinding.Style.DOCUMENT, use = SOAPBinding.Use.LITERAL)
public interface CourseService {
    
    @WebMethod(operationName = "addCourse")
    @WebResult(name = "courseId")
    int addCourse(
        @WebParam(name = "course") @XmlElement(required = true) Course course
    );
    
    @WebMethod(operationName = "getCourse")
    @WebResult(name = "course")
    Course getCourse(
        @WebParam(name = "courseId") int courseId
    );
    
    @WebMethod(operationName = "getAllCourses")
    @WebResult(name = "courses")
    List<Course> getAllCourses();
    
    @WebMethod(operationName = "updateCourse")
    @WebResult(name = "success")
    boolean updateCourse(
        @WebParam(name = "course") @XmlElement(required = true) Course course
    );
    
    @WebMethod(operationName = "deleteCourse")
    @WebResult(name = "success")
    boolean deleteCourse(
        @WebParam(name = "courseId") int courseId
    );
    
    @WebMethod(operationName = "getCourseSchedule")
    @WebResult(name = "schedule")
    String getCourseSchedule(
        @WebParam(name = "courseCode") String courseCode
    );
    
    @WebMethod(operationName = "getCoursesByProfessor")
    @WebResult(name = "courses")
    List<Course> getCoursesByProfessor(
        @WebParam(name = "professorName") String professorName
    );
}

