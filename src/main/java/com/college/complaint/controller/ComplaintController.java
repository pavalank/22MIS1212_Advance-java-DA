package com.college.complaint.controller;

import com.college.complaint.model.Complaint;
import com.college.complaint.service.ComplaintService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Optional;

/**
 * Controller class for handling student complaint management.
 * This controller focuses on student-specific operations only.
 */
@Controller
@RequestMapping("/complaints")
public class ComplaintController {
    
    private final ComplaintService complaintService;
    
    @Autowired
    public ComplaintController(ComplaintService complaintService) {
        this.complaintService = complaintService;
    }
    
    /**
     * Display the complaint form
     */
    @GetMapping("/form")
    public String showComplaintForm(Model model) {
        model.addAttribute("complaint", new Complaint());
        return "complaint-form";
    }
    
    /**
     * Handle complaint form submission
     */
    @PostMapping("/submit")
    public String submitComplaint(@Valid @ModelAttribute("complaint") Complaint complaint,
                                 BindingResult bindingResult,
                                 HttpSession session,
                                 RedirectAttributes redirectAttributes) {
        
        if (bindingResult.hasErrors()) {
            return "complaint-form";
        }
        
        try {
            // Store student ID in session for future reference
            session.setAttribute("studentId", complaint.getStudentId());
            session.setAttribute("studentName", complaint.getName());
            
            Complaint savedComplaint = complaintService.saveComplaint(complaint);
            redirectAttributes.addFlashAttribute("successMessage", 
                "Complaint submitted successfully! Your complaint ID is: " + savedComplaint.getId());
            return "redirect:/complaints/my-complaints";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Error submitting complaint. Please try again.");
            return "redirect:/complaints/form";
        }
    }
    
    /**
     * Display student's own complaints
     */
    @GetMapping("/my-complaints")
    public String listMyComplaints(HttpSession session, Model model, RedirectAttributes redirectAttributes) {
        String studentId = (String) session.getAttribute("studentId");
        
        if (studentId == null) {
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Please submit a complaint first to view your complaints.");
            return "redirect:/complaints/form";
        }
        
        List<Complaint> complaints = complaintService.getComplaintsByStudentId(studentId);
        model.addAttribute("complaints", complaints);
        model.addAttribute("studentName", session.getAttribute("studentName"));
        return "my-complaints";
    }
    
    /**
     * Display all complaints with summary stats
     */
    @GetMapping("/list")
    public String listAllComplaints(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Object authUser = session.getAttribute("authUser");
        if (authUser == null || !"ADMIN".equals(((com.college.complaint.model.User) authUser).getRole())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Admin login required");
            return "redirect:/auth/login";
        }
        List<Complaint> complaints = complaintService.getAllComplaints();
        model.addAttribute("complaints", complaints);
        model.addAttribute("totalComplaints", complaintService.getTotalComplaints());
        model.addAttribute("pendingComplaints", complaintService.getPendingComplaintsCount());
        return "complaint-list";
    }

    /**
     * View complaint details by ID
     */
    @GetMapping("/{id}")
    public String viewComplaint(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes, HttpSession session) {
        Object authUser = session.getAttribute("authUser");
        if (authUser == null || !"ADMIN".equals(((com.college.complaint.model.User) authUser).getRole())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Admin login required");
            return "redirect:/auth/login";
        }
        Optional<Complaint> complaintOpt = complaintService.getComplaintById(id);
        if (complaintOpt.isPresent()) {
            model.addAttribute("complaint", complaintOpt.get());
            return "complaint-details";
        }
        redirectAttributes.addFlashAttribute("errorMessage", "Complaint not found.");
        return "redirect:/complaints/list";
    }

    /**
     * Update complaint status (admin action for demo)
     */
    @PostMapping("/{id}/status")
    public String updateStatus(@PathVariable Long id, @RequestParam String status, RedirectAttributes redirectAttributes, HttpSession session) {
        Object authUser = session.getAttribute("authUser");
        if (authUser == null || !"ADMIN".equals(((com.college.complaint.model.User) authUser).getRole())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Admin login required");
            return "redirect:/auth/login";
        }
        Complaint updated = complaintService.updateComplaintStatus(id, status);
        if (updated != null) {
            redirectAttributes.addFlashAttribute("successMessage", "Status updated to " + status + " for complaint #" + id);
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Failed to update status. Complaint not found.");
        }
        return "redirect:/complaints/" + id;
    }

    /**
     * Search endpoints
     */
    @GetMapping("/search/department")
    public String searchByDepartment(@RequestParam String department, Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Object authUser = session.getAttribute("authUser");
        if (authUser == null || !"ADMIN".equals(((com.college.complaint.model.User) authUser).getRole())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Admin login required");
            return "redirect:/auth/login";
        }
        List<Complaint> complaints = complaintService.getComplaintsByDepartment(department);
        model.addAttribute("complaints", complaints);
        model.addAttribute("totalComplaints", complaintService.getTotalComplaints());
        model.addAttribute("pendingComplaints", complaintService.getPendingComplaintsCount());
        model.addAttribute("searchType", "Department");
        model.addAttribute("searchValue", department);
        return "complaint-list";
    }

    @GetMapping("/search/category")
    public String searchByCategory(@RequestParam String category, Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Object authUser = session.getAttribute("authUser");
        if (authUser == null || !"ADMIN".equals(((com.college.complaint.model.User) authUser).getRole())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Admin login required");
            return "redirect:/auth/login";
        }
        List<Complaint> complaints = complaintService.getComplaintsByCategory(category);
        model.addAttribute("complaints", complaints);
        model.addAttribute("totalComplaints", complaintService.getTotalComplaints());
        model.addAttribute("pendingComplaints", complaintService.getPendingComplaintsCount());
        model.addAttribute("searchType", "Category");
        model.addAttribute("searchValue", category);
        return "complaint-list";
    }

    @GetMapping("/search/name")
    public String searchByName(@RequestParam String name, Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Object authUser = session.getAttribute("authUser");
        if (authUser == null || !"ADMIN".equals(((com.college.complaint.model.User) authUser).getRole())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Admin login required");
            return "redirect:/auth/login";
        }
        List<Complaint> complaints = complaintService.getComplaintsByName(name);
        model.addAttribute("complaints", complaints);
        model.addAttribute("totalComplaints", complaintService.getTotalComplaints());
        model.addAttribute("pendingComplaints", complaintService.getPendingComplaintsCount());
        model.addAttribute("searchType", "Name");
        model.addAttribute("searchValue", name);
        return "complaint-list";
    }

    /**
     * Statistics dashboard
     */
    @GetMapping("/statistics")
    public String statistics(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Object authUser = session.getAttribute("authUser");
        if (authUser == null || !"ADMIN".equals(((com.college.complaint.model.User) authUser).getRole())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Admin login required");
            return "redirect:/auth/login";
        }
        model.addAttribute("totalComplaints", complaintService.getTotalComplaints());
        model.addAttribute("pendingComplaints", complaintService.getPendingComplaintsCount());
        model.addAttribute("departmentStats", complaintService.getComplaintStatsByDepartment());
        model.addAttribute("categoryStats", complaintService.getComplaintStatsByCategory());
        return "complaint-statistics";
    }

    /**
     * Display complaint details for editing
     */
    @GetMapping("/edit/{id}")
    public String editComplaint(@PathVariable Long id, HttpSession session, 
                               Model model, RedirectAttributes redirectAttributes) {
        String studentId = (String) session.getAttribute("studentId");
        
        if (studentId == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Session expired. Please submit a complaint first.");
            return "redirect:/complaints/form";
        }
        
        Optional<Complaint> complaintOpt = complaintService.getComplaintById(id);
        if (complaintOpt.isPresent()) {
            Complaint complaint = complaintOpt.get();
            
            // Check if complaint belongs to student and can be edited
            if (!complaintService.isComplaintOwnedByStudent(complaint, studentId)) {
                redirectAttributes.addFlashAttribute("errorMessage", "You can only edit your own complaints.");
                return "redirect:/complaints/my-complaints";
            }
            
            if (!complaintService.canEditComplaint(complaint)) {
                redirectAttributes.addFlashAttribute("errorMessage", 
                    "This complaint cannot be edited as it's no longer pending.");
                return "redirect:/complaints/my-complaints";
            }
            
            model.addAttribute("complaint", complaint);
            return "complaint-edit";
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Complaint not found.");
            return "redirect:/complaints/my-complaints";
        }
    }
    
    /**
     * Handle complaint update
     */
    @PostMapping("/update")
    public String updateComplaint(@Valid @ModelAttribute("complaint") Complaint complaint,
                                 BindingResult bindingResult,
                                 HttpSession session,
                                 RedirectAttributes redirectAttributes) {
        
        if (bindingResult.hasErrors()) {
            return "complaint-edit";
        }
        
        String studentId = (String) session.getAttribute("studentId");
        
        if (studentId == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Session expired.");
            return "redirect:/complaints/form";
        }
        
        try {
            Optional<Complaint> existingComplaintOpt = complaintService.getComplaintById(complaint.getId());
            if (existingComplaintOpt.isPresent()) {
                Complaint existingComplaint = existingComplaintOpt.get();
                
                // Verify ownership and editability
                if (!complaintService.isComplaintOwnedByStudent(existingComplaint, studentId)) {
                    redirectAttributes.addFlashAttribute("errorMessage", "You can only edit your own complaints.");
                    return "redirect:/complaints/my-complaints";
                }
                
                if (!complaintService.canEditComplaint(existingComplaint)) {
                    redirectAttributes.addFlashAttribute("errorMessage", 
                        "This complaint cannot be edited as it's no longer pending.");
                    return "redirect:/complaints/my-complaints";
                }
                
                // Update the complaint
                existingComplaint.setName(complaint.getName());
                existingComplaint.setDepartment(complaint.getDepartment());
                existingComplaint.setCategory(complaint.getCategory());
                existingComplaint.setDescription(complaint.getDescription());
                
                complaintService.saveComplaint(existingComplaint);
                redirectAttributes.addFlashAttribute("successMessage", "Complaint updated successfully!");
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", "Complaint not found.");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Error updating complaint. Please try again.");
        }
        
        return "redirect:/complaints/my-complaints";
    }
    
    /**
     * Delete a complaint
     */
    @PostMapping("/delete/{id}")
    public String deleteComplaint(@PathVariable Long id, HttpSession session, RedirectAttributes redirectAttributes) {
        String studentId = (String) session.getAttribute("studentId");
        
        if (studentId == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Session expired.");
            return "redirect:/complaints/form";
        }
        
        try {
            Optional<Complaint> complaintOpt = complaintService.getComplaintById(id);
            if (complaintOpt.isPresent()) {
                Complaint complaint = complaintOpt.get();
                
                // Check ownership and editability
                if (!complaintService.isComplaintOwnedByStudent(complaint, studentId)) {
                    redirectAttributes.addFlashAttribute("errorMessage", "You can only delete your own complaints.");
                    return "redirect:/complaints/my-complaints";
                }
                
                if (!complaintService.canEditComplaint(complaint)) {
                    redirectAttributes.addFlashAttribute("errorMessage", 
                        "This complaint cannot be deleted as it's no longer pending.");
                    return "redirect:/complaints/my-complaints";
                }
                
                boolean deleted = complaintService.deleteComplaint(id);
                if (deleted) {
                    redirectAttributes.addFlashAttribute("successMessage", "Complaint deleted successfully!");
                } else {
                    redirectAttributes.addFlashAttribute("errorMessage", "Complaint not found.");
                }
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", "Complaint not found.");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Error deleting complaint. Please try again.");
        }
        
        return "redirect:/complaints/my-complaints";
    }
    
    /**
     * Home page redirect
     */
    @GetMapping("/")
    public String home() {
        return "redirect:/auth/login";
    }
}