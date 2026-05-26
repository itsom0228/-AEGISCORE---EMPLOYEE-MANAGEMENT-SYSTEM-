package com.aegiscore.controller;

import com.aegiscore.entity.*;
import com.aegiscore.dao.*;
import com.aegiscore.service.GeoLocationService;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.Optional;

/**
 * Controller for Employee dashboard operations.
 * Only accessible by users with ROLE_EMPLOYEE.
 */
@Controller
@RequestMapping("/employee")
public class EmployeeController {

    private final EmployeeRepository employeeRepository;
    private final LeaveRequestRepository leaveRequestRepository;
    private final TicketRepository ticketRepository;
    private final NoticeRepository noticeRepository;
    private final TaskRepository taskRepository;
    private final AttendanceRepository attendanceRepository;
    private final GeoLocationService geoLocationService;

    public EmployeeController(EmployeeRepository employeeRepository,
                              LeaveRequestRepository leaveRequestRepository,
                              TicketRepository ticketRepository,
                              NoticeRepository noticeRepository,
                              TaskRepository taskRepository,
                              AttendanceRepository attendanceRepository,
                              GeoLocationService geoLocationService) {
        this.employeeRepository = employeeRepository;
        this.leaveRequestRepository = leaveRequestRepository;
        this.ticketRepository = ticketRepository;
        this.noticeRepository = noticeRepository;
        this.taskRepository = taskRepository;
        this.attendanceRepository = attendanceRepository;
        this.geoLocationService = geoLocationService;
    }

    /**
     * Employee dashboard — displays the logged-in employee's profile card and features.
     */
    @GetMapping("/dashboard")
    public String employeeDashboard(Model model, Authentication authentication) {
        String email = authentication.getName();
        Employee employee = employeeRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Employee not found: " + email));

        model.addAttribute("employee", employee);
        model.addAttribute("notices", noticeRepository.findAllByOrderByPublishedDateDesc());
        model.addAttribute("tasks", taskRepository.findByEmployeeIdAndIsDoneFalse(employee.getId()));
        model.addAttribute("myLeaves", leaveRequestRepository.findByEmployeeIdOrderByStartDateDesc(employee.getId()));
        model.addAttribute("myTickets", ticketRepository.findByEmployeeIdOrderByCreatedAtDesc(employee.getId()));
        
        Optional<Attendance> todayAttendance = attendanceRepository.findByEmployeeIdAndPunchDate(employee.getId(), LocalDate.now());
        model.addAttribute("punchedIn", todayAttendance.map(a -> a.getPunchInTime() != null).orElse(false));
        model.addAttribute("punchedOut", todayAttendance.map(a -> a.getPunchOutTime() != null).orElse(false));
        
        return "employee-dashboard";
    }

    // ──────────────────────────────────────────────
    // Employee Actions
    // ──────────────────────────────────────────────

    @PostMapping("/submit-leave")
    public String submitLeave(@RequestParam String startDate, @RequestParam String endDate, @RequestParam String reason, Authentication authentication, RedirectAttributes redirectAttributes) {
        Employee employee = employeeRepository.findByEmail(authentication.getName()).orElseThrow();
        LeaveRequest leave = new LeaveRequest();
        leave.setEmployee(employee);
        leave.setStartDate(LocalDate.parse(startDate));
        leave.setEndDate(LocalDate.parse(endDate));
        leave.setReason(reason);
        leaveRequestRepository.save(leave);
        redirectAttributes.addFlashAttribute("success", "Leave request submitted successfully.");
        return "redirect:/employee/dashboard";
    }

    @PostMapping("/raise-ticket")
    public String raiseTicket(@RequestParam String issue, Authentication authentication, RedirectAttributes redirectAttributes) {
        Employee employee = employeeRepository.findByEmail(authentication.getName()).orElseThrow();
        Ticket ticket = new Ticket();
        ticket.setEmployee(employee);
        ticket.setIssue(issue);
        ticketRepository.save(ticket);
        redirectAttributes.addFlashAttribute("success", "IT Ticket raised successfully.");
        return "redirect:/employee/dashboard";
    }

    @PostMapping("/mark-task-done/{taskId}")
    public String markTaskDone(@PathVariable Long taskId, Authentication authentication, RedirectAttributes redirectAttributes) {
        taskRepository.findById(taskId).ifPresent(task -> {
            if(task.getEmployee().getEmail().equals(authentication.getName())) {
                task.setDone(true);
                taskRepository.save(task);
            }
        });
        redirectAttributes.addFlashAttribute("success", "Task marked as done!");
        return "redirect:/employee/dashboard";
    }

    @PostMapping("/punch")
    public String punchAttendance(@RequestParam("action") String action, 
                                  @RequestParam("lat") double lat, 
                                  @RequestParam("lng") double lng, 
                                  Authentication authentication, 
                                  RedirectAttributes redirectAttributes) {
        
        if (!geoLocationService.isWithinOfficeRadius(lat, lng)) {
            redirectAttributes.addFlashAttribute("error", "Anti-Fake Punch: You are not within the allowed office radius.");
            return "redirect:/employee/dashboard";
        }

        Employee employee = employeeRepository.findByEmail(authentication.getName()).orElseThrow();
        LocalDate today = LocalDate.now();

        Attendance attendance = attendanceRepository.findByEmployeeIdAndPunchDate(employee.getId(), today)
                .orElseGet(() -> {
                    Attendance newAtt = new Attendance();
                    newAtt.setEmployee(employee);
                    newAtt.setPunchDate(today);
                    return newAtt;
                });

        if ("in".equalsIgnoreCase(action)) {
            if (attendance.getPunchInTime() != null) {
                redirectAttributes.addFlashAttribute("error", "You have already punched in today.");
            } else {
                attendance.setPunchInTime(LocalDateTime.now());
                attendance.setLatitude(lat);
                attendance.setLongitude(lng);
                attendanceRepository.save(attendance);
                redirectAttributes.addFlashAttribute("success", "Successfully Punched In! Working location verified.");
            }
        } else if ("out".equalsIgnoreCase(action)) {
            if (attendance.getPunchOutTime() != null) {
                redirectAttributes.addFlashAttribute("error", "You have already punched out today.");
            } else if (attendance.getPunchInTime() == null) {
                redirectAttributes.addFlashAttribute("error", "You must punch in first.");
            } else {
                attendance.setPunchOutTime(LocalDateTime.now());
                long minutes = ChronoUnit.MINUTES.between(attendance.getPunchInTime(), attendance.getPunchOutTime());
                attendance.setTotalHours(minutes / 60.0);
                attendanceRepository.save(attendance);
                redirectAttributes.addFlashAttribute("success", "Successfully Punched Out! Total hours logged.");
            }
        }
        
        return "redirect:/employee/dashboard";
    }

    @PostMapping("/edit-profile")
    public String editProfile(@ModelAttribute Employee updatedProfile, Authentication authentication, RedirectAttributes redirectAttributes) {
        String email = authentication.getName();
        employeeRepository.findByEmail(email).ifPresent(emp -> {
            emp.setName(updatedProfile.getName());
            emp.setPhone(updatedProfile.getPhone());
            emp.setDob(updatedProfile.getDob());
            emp.setGender(updatedProfile.getGender());
            employeeRepository.save(emp);
            redirectAttributes.addFlashAttribute("success", "Profile updated successfully.");
        });
        
        return "redirect:/employee/dashboard";
    }
}
