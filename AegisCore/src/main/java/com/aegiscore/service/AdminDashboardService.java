package com.aegiscore.service;

import com.aegiscore.dao.*;
import com.aegiscore.entity.*;
import org.springframework.stereotype.Service;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.UUID;

@Service
public class AdminDashboardService {

    private final EmployeeRepository employeeRepository;
    private final AdminRepository adminRepository;
    private final LeaveRequestRepository leaveRequestRepository;
    private final TaskRepository taskRepository;
    private final PasswordEncoder passwordEncoder;
    private final EmailService emailService;

    public AdminDashboardService(EmployeeRepository employeeRepository,
                                 AdminRepository adminRepository,
                                 LeaveRequestRepository leaveRequestRepository,
                                 TaskRepository taskRepository,
                                 PasswordEncoder passwordEncoder,
                                 EmailService emailService) {
        this.employeeRepository = employeeRepository;
        this.adminRepository = adminRepository;
        this.leaveRequestRepository = leaveRequestRepository;
        this.taskRepository = taskRepository;
        this.passwordEncoder = passwordEncoder;
        this.emailService = emailService;
    }

    public String addEmployee(Employee employee) {
        if (employeeRepository.existsByEmail(employee.getEmail())) {
            return "Email already exists";
        }

        String plainPassword = employee.getPassword();
        if (plainPassword == null || plainPassword.isEmpty()) {
            plainPassword = UUID.randomUUID().toString().substring(0, 8);
        }

        employee.setPassword(passwordEncoder.encode(plainPassword));

        if (employee.getRole() == null) {
            employee.setRole(Role.ROLE_EMPLOYEE);
        }

        employeeRepository.save(employee);
        emailService.sendWelcomeEmail(employee.getEmail(), employee.getName(), plainPassword);
        return "Success";
    }

    public void approveEmployee(Long id) {
        Employee emp = employeeRepository.findById(id).orElse(null);
        if (emp != null) {
            emp.setIsApproved(true);
            employeeRepository.save(emp);
        }
    }

    public void approveLeave(Long id) {
        LeaveRequest leave = leaveRequestRepository.findById(id).orElse(null);
        if (leave != null) {
            leave.setStatus(LeaveRequest.LeaveStatus.APPROVED);
            leaveRequestRepository.save(leave);
        }
    }

    public void rejectLeave(Long id) {
        LeaveRequest leave = leaveRequestRepository.findById(id).orElse(null);
        if (leave != null) {
            leave.setStatus(LeaveRequest.LeaveStatus.REJECTED);
            leaveRequestRepository.save(leave);
        }
    }

    public void assignTask(Long employeeId, String description) {
        Employee emp = employeeRepository.findById(employeeId).orElse(null);
        if (emp != null) {
            Task task = new Task();
            task.setEmployee(emp);
            task.setDescription(description);
            taskRepository.save(task);
        }
    }
}
