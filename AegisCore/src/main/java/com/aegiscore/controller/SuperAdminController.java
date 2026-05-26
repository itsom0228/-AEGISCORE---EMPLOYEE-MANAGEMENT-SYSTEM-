package com.aegiscore.controller;

import com.aegiscore.entity.*;
import com.aegiscore.dao.*;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * Controller for SuperAdmin dashboard operations.
 * Only accessible by users with ROLE_SUPERADMIN.
 */
@Controller
@RequestMapping("/superadmin")
public class SuperAdminController {

    private final SuperAdminRepository superAdminRepository;
    private final AdminRepository adminRepository;
    private final EmployeeRepository employeeRepository;
    private final NoticeRepository noticeRepository;
    private final PasswordEncoder passwordEncoder;

    public SuperAdminController(SuperAdminRepository superAdminRepository,
                                AdminRepository adminRepository,
                                EmployeeRepository employeeRepository,
                                NoticeRepository noticeRepository,
                                PasswordEncoder passwordEncoder) {
        this.superAdminRepository = superAdminRepository;
        this.adminRepository = adminRepository;
        this.employeeRepository = employeeRepository;
        this.noticeRepository = noticeRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping("/dashboard")
    public String superAdminDashboard(Model model, Authentication authentication) {
        String email = authentication.getName();
        java.util.Optional<SuperAdmin> superAdminOpt = superAdminRepository.findByEmail(email);
        
        if (superAdminOpt.isEmpty()) {
            return "redirect:/login";
        }
        
        SuperAdmin superAdmin = superAdminOpt.get();

        // Super Admin sees ALL employees across ALL departments
        List<Employee> allEmployees = employeeRepository.findAll();
        List<Admin> allAdmins = adminRepository.findAll();

        model.addAttribute("superAdmin", superAdmin);
        model.addAttribute("currentUser", superAdmin.getName());
        model.addAttribute("employees", allEmployees);
        model.addAttribute("admins", allAdmins);
        model.addAttribute("notices", noticeRepository.findAllByOrderByPublishedDateDesc());
        
        // Command Center Stats
        model.addAttribute("totalEmployees", allEmployees.size());
        model.addAttribute("totalAdmins", allAdmins.size());

        return "superadmin-dashboard";
    }

    @PostMapping("/add-admin")
    public String addAdmin(@RequestParam("name") String name,
                           @RequestParam("email") String email,
                           @RequestParam("password") String password,
                           @RequestParam("department") String department,
                           RedirectAttributes redirectAttributes) {

        if (adminRepository.existsByEmail(email) || superAdminRepository.existsByEmail(email)) {
            redirectAttributes.addFlashAttribute("error", "An Admin with this email already exists.");
            return "redirect:/superadmin/dashboard";
        }
        
        Admin newAdmin = new Admin();
        newAdmin.setName(name);
        newAdmin.setEmail(email);
        newAdmin.setPassword(passwordEncoder.encode(password));
        newAdmin.setDepartment(department);
        
        adminRepository.save(newAdmin);
        
        redirectAttributes.addFlashAttribute("success", "New Department Administrator added successfully.");
        return "redirect:/superadmin/dashboard";
    }

    @PostMapping("/add-notice")
    public String addNotice(@RequestParam String content, RedirectAttributes redirectAttributes) {
        Notice notice = new Notice();
        notice.setContent(content);
        noticeRepository.save(notice);
        redirectAttributes.addFlashAttribute("success", "Notice broadcasted successfully to all employees.");
        return "redirect:/superadmin/dashboard";
    }

    @PostMapping("/edit-profile")
    public String editProfile(@ModelAttribute SuperAdmin updatedProfile, Authentication authentication, RedirectAttributes redirectAttributes) {
        String email = authentication.getName();
        superAdminRepository.findByEmail(email).ifPresent(superAdmin -> {
            superAdmin.setName(updatedProfile.getName());
            superAdmin.setPhone(updatedProfile.getPhone());
            superAdmin.setDob(updatedProfile.getDob());
            superAdmin.setGender(updatedProfile.getGender());
            superAdminRepository.save(superAdmin);
            redirectAttributes.addFlashAttribute("success", "Super Admin profile updated successfully.");
        });
        
        return "redirect:/superadmin/dashboard";
    }
}
