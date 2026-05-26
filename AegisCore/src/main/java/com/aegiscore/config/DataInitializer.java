package com.aegiscore.config;

import com.aegiscore.entity.*;
import com.aegiscore.dao.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.LocalDate;

/**
 * Seeds initial admin and employee data on application startup.
 * Only inserts if the database is empty (idempotent).
 */
@Configuration
public class DataInitializer {

    private static final Logger log = LoggerFactory.getLogger(DataInitializer.class);

    @Bean
    CommandLineRunner initDatabase(EmployeeRepository employeeRepository,
                                   AdminRepository adminRepository,
                                   SuperAdminRepository superAdminRepository,
                                   NoticeRepository noticeRepository,
                                   TaskRepository taskRepository,
                                   PasswordEncoder passwordEncoder) {
        return args -> {
            boolean didSeed = false;

            // Seed Super Admin
            if (superAdminRepository.count() == 0) {
                SuperAdmin superAdmin = new SuperAdmin(
                        "Master Commander",
                        "Super@app",
                        passwordEncoder.encode("super123")
                );
                superAdminRepository.save(superAdmin);
                log.info("  ✓ Seeded Super Admin: Super@app");
                didSeed = true;
            }

            // Seed Admin Account
            if (adminRepository.count() == 0) {
                Admin defaultAdmin = new Admin(
                        "HR Administrator",
                        "admin@gmail.com",
                        passwordEncoder.encode("admin123"),
                        "HR"
                );
                adminRepository.save(defaultAdmin);
                log.info("  ✓ Seeded HR Admin: admin@gmail.com");
                didSeed = true;
            }

            // Seed Employees
            if (employeeRepository.count() == 0) {
                log.info("═══════════════════════════════════════════");
                log.info("  Seeding AegisCore with initial employee data...");
                log.info("═══════════════════════════════════════════");

                Employee emp1 = new Employee();
                emp1.setName("Rahul Sharma");
                emp1.setEmail("rahul@aegiscore.com");
                emp1.setPassword(passwordEncoder.encode("emp123"));
                emp1.setRole(Role.ROLE_EMPLOYEE);
                emp1.setSalary(75000.00);
                emp1.setIsApproved(true);
                emp1.setDateOfJoining(LocalDate.now());

                Employee emp2 = new Employee();
                emp2.setName("Priya Patel");
                emp2.setEmail("priya@aegiscore.com");
                emp2.setPassword(passwordEncoder.encode("emp123"));
                emp2.setRole(Role.ROLE_EMPLOYEE);
                emp2.setSalary(82000.00);
                emp2.setIsApproved(true);
                emp2.setDateOfJoining(LocalDate.now());

                employeeRepository.save(emp1);
                employeeRepository.save(emp2);

                // Add sample Notices
                Notice notice1 = new Notice();
                notice1.setContent("Office closed for Diwali from 10th to 14th November.");
                noticeRepository.save(notice1);

                // Add sample Tasks
                Task task1 = new Task();
                task1.setEmployee(emp1);
                task1.setDescription("Complete Q3 Financial Report");
                taskRepository.save(task1);

                log.info("  ✓ Employees seeded along with notices and tasks.");
                log.info("═══════════════════════════════════════════");
            }
        };
    }
}
