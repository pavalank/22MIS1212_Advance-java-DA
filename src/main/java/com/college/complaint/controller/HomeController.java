package com.college.complaint.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * Home controller to handle root path and redirect to complaints list.
 */
@Controller
public class HomeController {
    
    /**
     * Handle root path and redirect to complaint form
     * @return redirect to complaint form
     */
    @GetMapping("/")
    public String home() {
        return "redirect:/auth/login";
    }
}
