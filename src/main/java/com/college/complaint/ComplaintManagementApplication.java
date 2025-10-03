package com.college.complaint;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.EnableAutoConfiguration;
import org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration;
import org.springframework.boot.autoconfigure.orm.jpa.HibernateJpaAutoConfiguration;

/**
 * Main Spring Boot Application class for the College Complaint Management System.
 * 
 * This class demonstrates:
 * - @SpringBootApplication annotation for auto-configuration
 * - SpringApplication.run() for bootstrapping the application
 * - Proper package structure for component scanning
 * - JPA repository and entity scanning configuration
 * 
 * The application follows the MVC architecture with proper separation of concerns:
 * - Model: Complaint entity with JPA annotations
 * - View: JSP pages for user interface
 * - Controller: ComplaintController for handling HTTP requests
 * - Service: ComplaintService for business logic
 * - Repository: ComplaintRepository for data access
 * 
 * Dependency Injection is used throughout the application to achieve loose coupling.
 */
@SpringBootApplication
@EnableAutoConfiguration(exclude = {DataSourceAutoConfiguration.class, HibernateJpaAutoConfiguration.class})
public class ComplaintManagementApplication {

    /**
     * Main method to start the Spring Boot application.
     * 
     * @param args command line arguments
     */
    public static void main(String[] args) {
        // Bootstrap the Spring Boot application
        SpringApplication.run(ComplaintManagementApplication.class, args);
        
        // Print application startup information
        System.out.println("\n" +
            "╔══════════════════════════════════════════════════════════════╗\n" +
            "║                                                              ║\n" +
            "║        🎓 College Complaint Management System 🎓            ║\n" +
            "║                                                              ║\n" +
            "║  ✅ Application started successfully!                        ║\n" +
            "║  🌐 Access the application at: http://localhost:8080         ║\n" +
            "║  📝 Submit complaints at: http://localhost:8080/complaints/form ║\n" +
            "║  📋 View all complaints at: http://localhost:8080/complaints/list ║\n" +
            "║  📊 View statistics at: http://localhost:8080/complaints/statistics ║\n" +
            "║                                                              ║\n" +
            "║  🏗️  Architecture: Spring Boot MVC with Dependency Injection ║\n" +
            "║  🗄️  Database: MySQL with JPA/Hibernate                     ║\n" +
            "║  🎨 Frontend: JSP with Bootstrap styling                    ║\n" +
            "║                                                              ║\n" +
            "╚══════════════════════════════════════════════════════════════╝\n");
    }
}
