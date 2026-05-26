package com.aegiscore.dao;

import com.aegiscore.entity.Employee;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * Repository for Employee entity with custom query methods.
 */
@Repository
public interface EmployeeRepository extends JpaRepository<Employee, Long> {

    /**
     * Find an employee by their email address.
     * Used by Spring Security for authentication.
     */
    Optional<Employee> findByEmail(String email);

    /**
     * Check if an employee exists with the given email.
     */
    boolean existsByEmail(String email);

    /**
     * Find all employees waiting for admin approval.
     */
    java.util.List<Employee> findByIsApprovedFalse();
    java.util.List<Employee> findByIsApprovedFalseAndDepartment(String department);
    
    // For directory and general listing
    java.util.List<Employee> findByIsApprovedTrue();
    java.util.List<Employee> findByIsApprovedTrueAndDepartment(String department);
    java.util.List<Employee> findByDepartment(String department);
}
