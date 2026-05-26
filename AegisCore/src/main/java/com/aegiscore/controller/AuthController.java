package com.aegiscore.controller;

import com.aegiscore.entity.Employee;
import com.aegiscore.entity.Role;
import com.aegiscore.dao.EmployeeRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;

/**
 * Controller handling authentication views (login/register).
 */
@Controller
public class AuthController {

    private final EmployeeRepository employeeRepository;
    private final PasswordEncoder passwordEncoder;

    public AuthController(EmployeeRepository employeeRepository, PasswordEncoder passwordEncoder) {
        this.employeeRepository = employeeRepository;
        this.passwordEncoder = passwordEncoder;
    }

    /**
     * Display the custom glassmorphism login page.
     */
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    /**
     * Redirect root URL to login.
     */
    @GetMapping("/")
    public String redirectToLogin() {
        return "redirect:/login";
    }

    /**
     * Display the registration page.
     */
    @GetMapping("/register")
    public String showRegistrationPage(Model model) {
        model.addAttribute("employee", new Employee());
        return "register";
    }

    /**
     * Process employee registration.
     */
    @PostMapping("/register")
    public String processRegistration(@ModelAttribute Employee employee, RedirectAttributes redirectAttributes) {
        if (employeeRepository.existsByEmail(employee.getEmail())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Email already exists!");
            return "redirect:/register";
        }

        // Set default properties for new registrations
        employee.setPassword(passwordEncoder.encode(employee.getPassword()));
        employee.setRole(Role.ROLE_EMPLOYEE);
        employee.setIsApproved(false);
        if (employee.getDateOfJoining() == null) {
            employee.setDateOfJoining(LocalDate.now());
        }
        if (employee.getSalary() == null) {
            employee.setSalary(1.0); // Can be updated by Admin once approved. Must be > 0 due to @Positive constraint
        }

        employeeRepository.save(employee);

        redirectAttributes.addFlashAttribute("successMessage", "Registration pending Admin approval.");
        return "redirect:/login";
    }
}
