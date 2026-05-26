package com.aegiscore.controller;

import com.aegiscore.entity.*;
import com.aegiscore.dao.*;
import com.aegiscore.service.AdminDashboardService;
import com.aegiscore.service.ExcelExportService;
import org.springframework.core.io.InputStreamResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.List;

/**
 * Controller for Admin dashboard operations.
 * Only accessible by users with ROLE_ADMIN.
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    private final EmployeeRepository employeeRepository;
    private final AdminRepository adminRepository;
    private final LeaveRequestRepository leaveRequestRepository;
    private final TicketRepository ticketRepository;
    private final ExcelExportService excelExportService;
    private final AdminDashboardService adminDashboardService;

    public AdminController(EmployeeRepository employeeRepository,
                           AdminRepository adminRepository,
                           LeaveRequestRepository leaveRequestRepository,
                           TicketRepository ticketRepository,
                           ExcelExportService excelExportService,
                           AdminDashboardService adminDashboardService) {
        this.employeeRepository = employeeRepository;
        this.adminRepository = adminRepository;
        this.leaveRequestRepository = leaveRequestRepository;
        this.ticketRepository = ticketRepository;
        this.excelExportService = excelExportService;
        this.adminDashboardService = adminDashboardService;
    }

    @GetMapping("/dashboard")
    public String adminDashboard(Model model, Authentication authentication) {
        String email = authentication.getName();
        Admin admin = adminRepository.findByEmail(email).orElse(null);
        
        if (admin == null) {
            return "redirect:/login";
        }
        
        String dept = admin.getDepartment();

        List<Employee> employees = employeeRepository.findByIsApprovedTrueAndDepartment(dept);
        List<Employee> pendingApprovals = employeeRepository.findByIsApprovedFalseAndDepartment(dept);
        List<LeaveRequest> leaveRequests = leaveRequestRepository.findByEmployeeDepartment(dept);
        List<Ticket> tickets = ticketRepository.findByEmployeeDepartment(dept);

        model.addAttribute("admin", admin);
        model.addAttribute("employees", employees);
        model.addAttribute("currentUser", admin.getName());
        model.addAttribute("currentDept", dept);
        model.addAttribute("newEmployee", new Employee());
        
        model.addAttribute("totalEmployees", employees.size());
        model.addAttribute("leaveRequests", leaveRequests);
        model.addAttribute("tickets", tickets);
        model.addAttribute("pendingApprovals", pendingApprovals);

        return "admin-dashboard";
    }

    @PostMapping("/add-employee")
    public String addEmployee(@ModelAttribute("newEmployee") Employee employee,
                              RedirectAttributes redirectAttributes) {
        
        String result = adminDashboardService.addEmployee(employee);
        
        if (result.equals("Email already exists")) {
            redirectAttributes.addFlashAttribute("error", "An employee with this email already exists.");
        } else {
            redirectAttributes.addFlashAttribute("success", "Employee added successfully! Email sent.");
        }
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/edit-profile")
    public String editProfile(@ModelAttribute Admin updatedProfile, Authentication authentication, RedirectAttributes redirectAttributes) {
        String email = authentication.getName();
        Admin admin = adminRepository.findByEmail(email).orElse(null);
        
        if (admin != null) {
            admin.setName(updatedProfile.getName());
            admin.setPhone(updatedProfile.getPhone());
            admin.setDob(updatedProfile.getDob());
            admin.setGender(updatedProfile.getGender());
            adminRepository.save(admin);
            redirectAttributes.addFlashAttribute("success", "Admin profile updated successfully.");
        }
        
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/edit-employee/{id}")
    public String editEmployeeForm(@PathVariable Long id, Model model, Authentication authentication) {
        String email = authentication.getName();
        Admin admin = adminRepository.findByEmail(email).orElse(null);
        if (admin == null) return "redirect:/login";
        
        String dept = admin.getDepartment();
        
        Employee employee = employeeRepository.findById(id).orElse(null);
        if (employee == null || employee.getDepartment() == null || !dept.equalsIgnoreCase(employee.getDepartment())) {
            return "redirect:/admin/dashboard";
        }

        model.addAttribute("employee", employee);
        model.addAttribute("currentDept", dept);
        return "edit-employee";
    }

    @PostMapping("/edit-employee/{id}")
    public String editEmployeeSubmit(@PathVariable Long id, @ModelAttribute Employee updatedEmp, Authentication authentication, RedirectAttributes redirectAttributes) {
        String email = authentication.getName();
        Admin admin = adminRepository.findByEmail(email).orElse(null);
        if (admin == null) return "redirect:/login";
        
        String dept = admin.getDepartment();
        
        Employee emp = employeeRepository.findById(id).orElse(null);
        if (emp != null && emp.getDepartment() != null && dept.equalsIgnoreCase(emp.getDepartment())) {
            emp.setName(updatedEmp.getName());
            emp.setPhone(updatedEmp.getPhone());
            emp.setDob(updatedEmp.getDob());
            emp.setGender(updatedEmp.getGender());
            emp.setEmploymentType(updatedEmp.getEmploymentType());
            emp.setJobRole(updatedEmp.getJobRole());
            
            if (updatedEmp.getSalary() != null && updatedEmp.getSalary() > 0) {
                emp.setSalary(updatedEmp.getSalary());
            }
            employeeRepository.save(emp);
            redirectAttributes.addFlashAttribute("success", "Employee updated successfully.");
        }
        
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/approve-employee/{id}")
    public String approveEmployee(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        adminDashboardService.approveEmployee(id);
        redirectAttributes.addFlashAttribute("success", "Employee Registration Approved!");
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/approve-leave/{id}")
    public String approveLeave(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        adminDashboardService.approveLeave(id);
        redirectAttributes.addFlashAttribute("success", "Leave Approved.");
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/reject-leave/{id}")
    public String rejectLeave(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        adminDashboardService.rejectLeave(id);
        redirectAttributes.addFlashAttribute("success", "Leave Rejected.");
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/assign-task")
    public String assignTask(@RequestParam Long employeeId, @RequestParam String description, RedirectAttributes redirectAttributes) {
        adminDashboardService.assignTask(employeeId, description);
        redirectAttributes.addFlashAttribute("success", "Task assigned.");
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/export/employees")
    public ResponseEntity<InputStreamResource> exportEmployees(Authentication authentication) {
        try {
            String email = authentication.getName();
            Admin admin = adminRepository.findByEmail(email).orElse(null);
            
            if (admin == null) {
                return ResponseEntity.status(403).build();
            }

            List<Employee> employees = employeeRepository.findByIsApprovedTrueAndDepartment(admin.getDepartment());
            ByteArrayInputStream in = excelExportService.exportEmployeesToExcel(employees);

            HttpHeaders headers = new HttpHeaders();
            headers.add("Content-Disposition", "attachment; filename=employees.xlsx");

            return ResponseEntity.ok()
                    .headers(headers)
                    .contentType(MediaType.parseMediaType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"))
                    .body(new InputStreamResource(in));
        } catch (IOException e) {
            return ResponseEntity.internalServerError().build();
        }
    }
}

