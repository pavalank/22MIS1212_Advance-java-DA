package com.college.complaint.service;

import com.college.complaint.model.Complaint;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;

/**
 * Service class for handling complaint business logic.
 * This class demonstrates the Service layer and uses Dependency Injection
 * to achieve loose coupling with the Repository layer.
 */
@Service
@Transactional
public class ComplaintService {

    private final InMemoryComplaintStore inMemoryComplaintStore;

    @Autowired
    public ComplaintService(InMemoryComplaintStore inMemoryComplaintStore) {
        this.inMemoryComplaintStore = inMemoryComplaintStore;
    }
    
    /**
     * Save a new complaint
     * @param complaint the complaint to save
     * @return the saved complaint with generated ID
     */
    public Complaint saveComplaint(Complaint complaint) {
        // Set creation timestamp if not already set
        if (complaint.getCreatedAt() == null) {
            complaint.setCreatedAt(LocalDateTime.now());
        }
        
        // Set default status if not provided
        if (complaint.getStatus() == null || complaint.getStatus().trim().isEmpty()) {
            complaint.setStatus("PENDING");
        }
        
        return inMemoryComplaintStore.save(complaint);
    }
    
    /**
     * Get all complaints
     * @return list of all complaints
     */
    @Transactional(readOnly = true)
    public List<Complaint> getAllComplaints() {
        return inMemoryComplaintStore.findAll();
    }
    
    /**
     * Get complaint by ID
     * @param id the complaint ID
     * @return optional complaint
     */
    @Transactional(readOnly = true)
    public Optional<Complaint> getComplaintById(Long id) {
        return inMemoryComplaintStore.findById(id);
    }
    
    /**
     * Get complaints by department
     * @param department the department name
     * @return list of complaints for the department
     */
    @Transactional(readOnly = true)
    public List<Complaint> getComplaintsByDepartment(String department) {
        return inMemoryComplaintStore.findByDepartment(department);
    }
    
    /**
     * Get complaints by category
     * @param category the complaint category
     * @return list of complaints for the category
     */
    @Transactional(readOnly = true)
    public List<Complaint> getComplaintsByCategory(String category) {
        return inMemoryComplaintStore.findByCategory(category);
    }
    
    /**
     * Get complaints by status
     * @param status the complaint status
     * @return list of complaints with the status
     */
    @Transactional(readOnly = true)
    public List<Complaint> getComplaintsByStatus(String status) {
        return inMemoryComplaintStore.findByStatus(status);
    }
    
    /**
     * Get complaints by student ID
     * @param studentId the student ID
     * @return list of complaints submitted by the student
     */
    @Transactional(readOnly = true)
    public List<Complaint> getComplaintsByStudentId(String studentId) {
        return inMemoryComplaintStore.findByStudentId(studentId);
    }
    
    /**
     * Get complaints by student name
     * @param name the student name
     * @return list of complaints submitted by the student
     */
    @Transactional(readOnly = true)
    public List<Complaint> getComplaintsByName(String name) {
        return inMemoryComplaintStore.findByNameIgnoreCase(name);
    }
    
    /**
     * Search complaints by description keyword
     * @param keyword the keyword to search
     * @return list of complaints containing the keyword
     */
    @Transactional(readOnly = true)
    public List<Complaint> searchComplaintsByDescription(String keyword) {
        return inMemoryComplaintStore.findByDescriptionContaining(keyword);
    }
    
    /**
     * Update complaint status
     * @param id the complaint ID
     * @param status the new status
     * @return updated complaint or null if not found
     */
    public Complaint updateComplaintStatus(Long id, String status) {
        Optional<Complaint> optionalComplaint = inMemoryComplaintStore.findById(id);
        if (optionalComplaint.isPresent()) {
            Complaint complaint = optionalComplaint.get();
            complaint.setStatus(status);
            return inMemoryComplaintStore.save(complaint);
        }
        return null;
    }
    
    /**
     * Delete a complaint
     * @param id the complaint ID
     * @return true if deleted, false if not found
     */
    public boolean deleteComplaint(Long id) {
        return inMemoryComplaintStore.deleteById(id);
    }
    
    /**
     * Get complaint statistics by department
     * @return list of department statistics
     */
    @Transactional(readOnly = true)
    public List<Object[]> getComplaintStatsByDepartment() {
        return inMemoryComplaintStore.getComplaintStatsByDepartment();
    }
    
    /**
     * Get complaint statistics by category
     * @return list of category statistics
     */
    @Transactional(readOnly = true)
    public List<Object[]> getComplaintStatsByCategory() {
        return inMemoryComplaintStore.getComplaintStatsByCategory();
    }
    
    /**
     * Get total number of complaints
     * @return total count
     */
    @Transactional(readOnly = true)
    public long getTotalComplaints() {
        return inMemoryComplaintStore.count();
    }
    
    /**
     * Get pending complaints count
     * @return pending complaints count
     */
    @Transactional(readOnly = true)
    public long getPendingComplaintsCount() {
        return inMemoryComplaintStore.findByStatus("PENDING").size();
    }
    
    /**
     * Check if a complaint can be edited (only PENDING status)
     * @param complaint the complaint to check
     * @return true if complaint can be edited
     */
    public boolean canEditComplaint(Complaint complaint) {
        return complaint != null && "PENDING".equals(complaint.getStatus());
    }
    
    /**
     * Check if a complaint belongs to a student
     * @param complaint the complaint to check
     * @param studentId the student ID
     * @return true if complaint belongs to student
     */
    public boolean isComplaintOwnedByStudent(Complaint complaint, String studentId) {
        return complaint != null && studentId != null && studentId.equals(complaint.getStudentId());
    }
}

@Component
class InMemoryComplaintStore {
    private final Map<Long, Complaint> idToComplaint = new ConcurrentHashMap<>();
    private final AtomicLong idSequence = new AtomicLong(1);

    public Complaint save(Complaint complaint) {
        if (complaint.getId() == null) {
            complaint.setId(idSequence.getAndIncrement());
        }
        idToComplaint.put(complaint.getId(), complaint);
        return complaint;
    }

    public Optional<Complaint> findById(Long id) {
        return Optional.ofNullable(idToComplaint.get(id));
    }

    public List<Complaint> findAll() {
        return new ArrayList<>(idToComplaint.values());
    }

    public boolean deleteById(Long id) {
        return idToComplaint.remove(id) != null;
    }

    public long count() {
        return idToComplaint.size();
    }

    public List<Complaint> findByDepartment(String department) {
        return filterBy(c -> department != null && department.equalsIgnoreCase(c.getDepartment()));
    }

    public List<Complaint> findByCategory(String category) {
        return filterBy(c -> category != null && category.equalsIgnoreCase(c.getCategory()));
    }

    public List<Complaint> findByStatus(String status) {
        return filterBy(c -> status != null && status.equalsIgnoreCase(c.getStatus()));
    }

    public List<Complaint> findByDepartmentAndCategory(String department, String category) {
        return filterBy(c ->
            department != null && category != null &&
            department.equalsIgnoreCase(c.getDepartment()) &&
            category.equalsIgnoreCase(c.getCategory())
        );
    }

    public List<Complaint> findByStudentId(String studentId) {
        return filterBy(c -> studentId != null && studentId.equalsIgnoreCase(c.getStudentId()));
    }

    public List<Complaint> findByNameIgnoreCase(String name) {
        return filterBy(c -> name != null && c.getName() != null && c.getName().equalsIgnoreCase(name));
    }

    public List<Complaint> findByDescriptionContaining(String keyword) {
        return filterBy(c -> keyword != null && c.getDescription() != null && c.getDescription().toLowerCase().contains(keyword.toLowerCase()));
    }

    public List<Object[]> getComplaintStatsByDepartment() {
        Map<String, Long> counts = new ConcurrentHashMap<>();
        for (Complaint c : idToComplaint.values()) {
            counts.merge(c.getDepartment(), 1L, Long::sum);
        }
        List<Object[]> result = new ArrayList<>();
        counts.forEach((k, v) -> result.add(new Object[]{k, v}));
        return result;
    }

    public List<Object[]> getComplaintStatsByCategory() {
        Map<String, Long> counts = new ConcurrentHashMap<>();
        for (Complaint c : idToComplaint.values()) {
            counts.merge(c.getCategory(), 1L, Long::sum);
        }
        List<Object[]> result = new ArrayList<>();
        counts.forEach((k, v) -> result.add(new Object[]{k, v}));
        return result;
    }

    private List<Complaint> filterBy(java.util.function.Predicate<Complaint> predicate) {
        List<Complaint> out = new ArrayList<>();
        for (Complaint c : idToComplaint.values()) {
            if (predicate.test(c)) {
                out.add(c);
            }
        }
        return out;
    }
}
