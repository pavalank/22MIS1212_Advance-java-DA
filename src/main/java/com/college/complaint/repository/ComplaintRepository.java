package com.college.complaint.repository;

import com.college.complaint.model.Complaint;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository interface for Complaint entity.
 * This interface demonstrates the Repository layer and uses Spring Data JPA
 * for database operations, ensuring loose coupling through Dependency Injection.
 */
@Repository
public interface ComplaintRepository extends JpaRepository<Complaint, Long> {
    
    /**
     * Find complaints by department
     * @param department the department name
     * @return list of complaints for the specified department
     */
    List<Complaint> findByDepartment(String department);
    
    /**
     * Find complaints by category
     * @param category the complaint category
     * @return list of complaints for the specified category
     */
    List<Complaint> findByCategory(String category);
    
    /**
     * Find complaints by status
     * @param status the complaint status
     * @return list of complaints with the specified status
     */
    List<Complaint> findByStatus(String status);
    
    /**
     * Find complaints by department and category
     * @param department the department name
     * @param category the complaint category
     * @return list of complaints matching both criteria
     */
    List<Complaint> findByDepartmentAndCategory(String department, String category);
    
    /**
     * Find complaints by student ID
     * @param studentId the student ID
     * @return list of complaints submitted by the student
     */
    List<Complaint> findByStudentId(String studentId);
    
    /**
     * Find complaints by name (case-insensitive)
     * @param name the student name
     * @return list of complaints submitted by the student
     */
    List<Complaint> findByNameIgnoreCase(String name);
    
    /**
     * Custom query to find complaints with description containing specific text
     * @param keyword the keyword to search in description
     * @return list of complaints containing the keyword in description
     */
    @Query("SELECT c FROM Complaint c WHERE c.description LIKE %:keyword%")
    List<Complaint> findByDescriptionContaining(@Param("keyword") String keyword);
    
    /**
     * Custom query to get complaint statistics by department
     * @return list of department names with complaint counts
     */
    @Query("SELECT c.department, COUNT(c) FROM Complaint c GROUP BY c.department")
    List<Object[]> getComplaintStatsByDepartment();
    
    /**
     * Custom query to get complaint statistics by category
     * @return list of categories with complaint counts
     */
    @Query("SELECT c.category, COUNT(c) FROM Complaint c GROUP BY c.category")
    List<Object[]> getComplaintStatsByCategory();
}
