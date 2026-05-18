package com.example.studentcrud.config;

import com.example.studentcrud.dao.StudentDAO;
import com.example.studentcrud.servlet.StudentServlet;
import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class ServletConfig {

    @Bean
    public ServletRegistrationBean<StudentServlet> studentServlet(StudentDAO studentDAO) {
        StudentServlet servlet = new StudentServlet(studentDAO);
        ServletRegistrationBean<StudentServlet> registration =
                new ServletRegistrationBean<>(servlet, "/students/*");
        registration.setName("StudentServlet");
        return registration;
    }
}
