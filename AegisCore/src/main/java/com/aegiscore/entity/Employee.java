package com.aegiscore.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

import org.hibernate.envers.Audited;

import java.time.LocalDate;

/**
 * Employee entity representing users in the AegisCore system.
 * Each employee has a role (ADMIN or EMPLOYEE) and associated salary.
 */
@Entity
@Table(name = "employees")
@Audited
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Name is required")
    @Column(nullable = false)
    private String name;

    @NotBlank(message = "Email is required")
    @Email(message = "Please provide a valid email address")
    @Column(nullable = false, unique = true)
    private String email;

    @NotBlank(message = "Password is required")
    @Column(nullable = false)
    private String password;

    @NotNull(message = "Role is required")
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Role role;

    @NotNull(message = "Salary is required")
    @Positive(message = "Salary must be a positive value")
    @Column(nullable = false)
    private Double salary;

    @Column(name = "department")
    private String department;

    @Column(name = "date_of_joining")
    private LocalDate dateOfJoining;

    @Column(name = "leave_balance_casual")
    private Integer leaveBalanceCasual = 5;

    @Column(name = "leave_balance_sick")
    private Integer leaveBalanceSick = 3;

    @Column(name = "allowances")
    private Double allowances = 0.0;

    @Column(name = "dob")
    private LocalDate dob;

    @Column(name = "phone", length = 20)
    private String phone;

    @Column(name = "employment_type", length = 50)
    private String employmentType;

    @Column(name = "gender", length = 10)
    private String gender;

    @Column(name = "job_role", length = 100)
    private String jobRole;

    @Column(name = "is_approved", nullable = false)
    private Boolean isApproved = false;

    // ──────────────────────────────────────────────
    // Constructors
    // ──────────────────────────────────────────────

    public Employee() {
    }

    public Employee(String name, String email, String password, Role role, Double salary) {
        this.name = name;
        this.email = email;
        this.password = password;
        this.role = role;
        this.salary = salary;
        this.dateOfJoining = LocalDate.now();
    }

    // ──────────────────────────────────────────────
    // Getters & Setters
    // ──────────────────────────────────────────────

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    public Double getSalary() {
        return salary;
    }

    public void setSalary(Double salary) {
        this.salary = salary;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public LocalDate getDateOfJoining() {
        return dateOfJoining;
    }

    public void setDateOfJoining(LocalDate dateOfJoining) {
        this.dateOfJoining = dateOfJoining;
    }

    public Integer getLeaveBalanceCasual() {
        return leaveBalanceCasual;
    }

    public void setLeaveBalanceCasual(Integer leaveBalanceCasual) {
        this.leaveBalanceCasual = leaveBalanceCasual;
    }

    public Integer getLeaveBalanceSick() {
        return leaveBalanceSick;
    }

    public void setLeaveBalanceSick(Integer leaveBalanceSick) {
        this.leaveBalanceSick = leaveBalanceSick;
    }

    public Double getAllowances() {
        return allowances;
    }

    public void setAllowances(Double allowances) {
        this.allowances = allowances;
    }

    public LocalDate getDob() {
        return dob;
    }

    public void setDob(LocalDate dob) {
        this.dob = dob;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmploymentType() {
        return employmentType;
    }

    public void setEmploymentType(String employmentType) {
        this.employmentType = employmentType;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getJobRole() {
        return jobRole;
    }

    public void setJobRole(String jobRole) {
        this.jobRole = jobRole;
    }

    public Boolean getIsApproved() {
        return isApproved;
    }

    public void setIsApproved(Boolean isApproved) {
        this.isApproved = isApproved;
    }

    @Override
    public String toString() {
        return "Employee{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", role=" + role +
                ", isApproved=" + isApproved +
                '}';
    }
}
