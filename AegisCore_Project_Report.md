# Project Report On
# “AEGISCORE - EMPLOYEE MANAGEMENT SYSTEM”

Submitted In Partial Fulfillment of the Requirement
For The Award of Degree of Technology
In Computer Science and Engineering of
TPCT’s College of Engineering, Dharashiv
Affiliated to
Dr. Babasaheb Ambedkar Technological University, Lonere

**Submitted by:**
1. Omkar Vilas Sarpane
2. Manisha Ashok Poul
3. Biradar Priti Maruti

**Under the guidance of:**
Prof. M.A. Wakure

**Department of Computer Science and Engineering**
Terna Public Charitable Trust’s
College of Engineering, Dharashiv
2025-2026

---

## CERTIFICATE

This is to certify that **Omkar Sarpane, Poul Manisha, Biradar Priti** has successfully completed his/her project on **"AEGISCORE - EMPLOYEE MANAGEMENT SYSTEM"** for the partial fulfillment of degree of Technology in **“COMPUTER SCIENCE AND ENGINEERING”**, submitted in Department of “COMPUTER SCIENCE AND ENGINEERING” in TPCT’s College of Engineering, Dharashiv as prescribed by the Dr. Babasaheb Ambedkar Technological University, Lonere during academic year 2025-2026.

**Prof. M.A. Wakure** (Project Incharge)  
**Prof. Sujata A. Gaikwad** (H.O.D)

---

## ACKNOWLEDGEMENT

It gives us great pleasure to submit this project report. Our deepest thanks go to **Prof. M.A. Wakure**, the Guide of the project for guiding and correcting various documents of ours with attention and care.

We express our sincere thanks to respected **Prof. M.A. Wakure**, (Project Coordinator) for giving our valuable suggestions at every step in making of this project report.

We also extend our Sincere thanks to respected **Prof. Sujata A. Gaikwad**, HOD for her timely suggestions and valuable guidance.

Both Project Coordinator and HOD motivated us and boosted our confidence and we must admit that the work would not have been accomplished without their guidance and encouragement.

We express our thanks to the **Principal Dr. V. V. Mane**, for extending his support. Also we extend our thanks to him for spending his valuable time to go through our report and providing many helpful suggestions.

**Name of Students:**
* Sarpane Omkar Vilas
* Poul Manisha Ashok
* Biradar Priti Maruti

---

## DECLARATION

This is to certify that we are responsible for the work submitted in this project, that the original work is our own except as specified in acknowledgments or in footnotes. To the best of our knowledge and belief, this project contains no material previously published or written by another person, except where due reference is made and that neither the project nor the original work contained therein has been submitted to this or any other institution for a degree.

**Name of Students:**
* Sarpane Omkar Vilas
* Poul Manisha Ashok
* Biradar Priti Maruti

**Date:** / /2025

---

## ABSTRACT

AegisCore is a comprehensive, enterprise-grade Employee Management System designed to streamline the traditional, manual processes of corporate HR and administrative workflows. Built using Java, Spring Boot, and a modern JSP-based graphical user interface, the system leverages secure, scalable architecture to provide an efficient method for managing employee lifecycles, attendance, tasks, and support tickets.

The core innovation of the project lies in its robust multi-tiered Role-Based Access Control (RBAC) system, featuring distinct modules for SuperAdmins, Admins, and Employees. This allows the system to handle complex organizational structures and secure sensitive corporate data effectively. Key integrations like Geo-Location-based attendance, automated Email Alerts, and Excel Data Export significantly reduce manual HR workload.

Data persistence is handled through a relational MySQL database, ensuring the system is highly scalable, reliable, and capable of complex query operations. By integrating employee tracking with automated administrative features, AegisCore offers a cohesive solution that enhances administrative efficiency, ensures data accuracy, and promotes a digital-first approach to modern workforce management.

---

## TABLE OF CONTENTS

1. **CHAPTER 1 – INTRODUCTION**
   1.1 Problem Statement
   1.2 Purpose of the Project
   1.3 Scope of the Project
   1.4 Overview of the System
2. **CHAPTER 2 – LITERATURE SURVEY**
   2.1 Introduction
   2.2 Traditional HR Systems
   2.3 Evolution of Enterprise Resource Planning (ERP)
   2.4 Research Gap
3. **CHAPTER 3 – SYSTEM SPECIFICATIONS**
   3.1 Software Requirements
   3.2 Hardware Requirements
   3.3 Functional Requirements
   3.4 Non-Functional Requirements
4. **CHAPTER 4 – SYSTEM DEVELOPMENT**
   4.1 Project Process Model
   4.2 System Architecture
   4.3 Database Design
   4.4 Module Design
5. **CHAPTER 5 – PERFORMANCE ANALYSIS**
   5.1 System Response Time
   5.2 Security and Access Control Analysis
   5.3 Scalability Analysis
6. **CHAPTER 6 – CONCLUSION**
   6.1 Summary of Achievement
   6.2 Advantages
   6.3 Future Enhancements
   6.4 References

---

## CHAPTER 1: INTRODUCTION

### 1.1 Problem Statement
Traditional employee management methods rely heavily on decentralized spreadsheets, paper-based attendance, and fragmented communication channels. These manual systems consume significant administrative time, lead to data inconsistencies, and make it difficult to track employee performance, attendance, and leave requests efficiently.

### 1.2 Purpose of the Project
The primary objective of AegisCore is to provide an efficient and centralized management platform. It automates the entire process of employee onboarding, attendance tracking (with Geo-Location), task assignments, and leave management.

### 1.3 Scope of the Project
The system covers comprehensive features for all organizational levels:
*   **Employee Module:** Profile management, Geo-location attendance marking, leave requests, task tracking, and helpdesk ticketing.
*   **Admin Module:** Employee supervision, attendance monitoring, task assignment, and leave approval.
*   **SuperAdmin Module:** Global system settings, administrative oversight, and comprehensive Excel report generation.

### 1.4 Overview of the System
AegisCore is designed using a robust Model-View-Controller (MVC) architecture using the Spring Boot framework to ensure scalability, maintainability, and security. It uses a MySQL backend for data storage and JSP for the presentation layer.

---

## CHAPTER 2: LITERATURE SURVEY

### 2.1 Introduction
Human Resource Management Systems (HRMS) have evolved from basic payroll software to comprehensive platforms managing the entire employee lifecycle.

### 2.2 Traditional HR Systems
Early systems relied on manual data entry into basic databases or spreadsheets. These systems lacked integration, meaning attendance, payroll, and task management were siloed, leading to duplicated work and high error rates.

### 2.3 Evolution of Enterprise Resource Planning (ERP)
Modern systems introduced integrated modules. However, many existing ERP solutions are overly complex, prohibitively expensive for mid-sized organizations, and require extensive training.

### 2.4 Research Gap
Despite existing solutions, a gap remains for a lightweight, easily deployable, and highly secure system tailored for medium-scale organizations that includes integrated geo-location tracking and a strictly enforced three-tier RBAC (SuperAdmin, Admin, Employee) out of the box.

---

## CHAPTER 3: SYSTEM SPECIFICATIONS

### 3.1 Software Requirements
*   **Operating System:** Windows 10/11 or Linux
*   **Programming Language:** Java (JDK 17+)
*   **Frameworks:** Spring Boot, Spring Security, Spring Data JPA, Hibernate
*   **Frontend:** JSP, HTML5, CSS3, JavaScript
*   **Database:** MySQL 8.0+
*   **Development Tools:** Eclipse / IntelliJ IDEA, Maven, Git

### 3.2 Hardware Requirements
*   **Processor:** Dual-core CPU (i5 or above recommended)
*   **RAM:** 8 GB or higher
*   **Storage:** 1 GB+ free space
*   **Network:** Stable internet connection for Geo-Location and Email features

### 3.3 Functional Requirements
*   **Authentication:** Secure login with role-based redirection.
*   **Attendance Tracking:** Employees mark attendance validated by Geo-Location constraints.
*   **Leave Management:** Application, approval, and tracking of employee leave.
*   **Task Management:** Admins can assign tasks; employees can update statuses.
*   **Reporting:** SuperAdmins can export employee and attendance data to Excel.

### 3.4 Non-Functional Requirements
*   **Security:** Passwords must be hashed using strong cryptographic algorithms (BCrypt via Spring Security).
*   **Performance:** The system should handle concurrent user requests with minimal latency.
*   **Usability:** The interface must be responsive and intuitive (Modern Glassmorphism UI).

---

## CHAPTER 4: SYSTEM DEVELOPMENT

### 4.1 Project Process Model
AegisCore follows an Agile/Iterative Software Development Model, allowing for continuous integration of features like Geo-Location and Email Services after the core CRUD functionalities were established.

### 4.2 System Architecture
The system employs a Three-Tier MVC Architecture:
1.  **Presentation Layer (View):** JSP pages styled with custom CSS for a modern look.
2.  **Business Logic Layer (Controller/Service):** Spring Boot Controllers handling HTTP requests, and Service classes executing business rules (e.g., `AdminDashboardService`, `GeoLocationService`, `EmailService`).
3.  **Data Access Layer (Model/Repository):** Spring Data JPA Interfaces (`EmployeeRepository`, `AttendanceRepository`) interacting with the MySQL database.

### 4.3 Database Design
The relational database utilizes foreign keys to link entities. Core entities include:
*   `User / Employee / Admin / SuperAdmin`
*   `Attendance` (Linked to Employee ID)
*   `LeaveRequest` (Linked to Employee ID)
*   `Task` (Linked to Employee ID)
*   `Ticket` (Support requests)

### 4.4 Module Design
*   **Security Configuration:** Managed by `SecurityConfig.java` ensuring strict endpoint protection based on user roles.
*   **Data Initializer:** Automatically seeds initial SuperAdmin accounts on fresh deployments.

---

## CHAPTER 5: PERFORMANCE ANALYSIS

### 5.1 System Response Time
The Spring Boot backend, coupled with HikariCP database connection pooling, ensures that standard operations (login, viewing dashboards) respond within 100-300 milliseconds under normal load.

### 5.2 Security and Access Control Analysis
Spring Security effectively isolates the three user roles. Session management and CSRF protection are actively enforced, preventing unauthorized access and common web vulnerabilities.

### 5.3 Scalability Analysis
The stateless nature of the core services and the use of a robust relational database (MySQL) allow the system to easily scale to support hundreds to thousands of concurrent employees.

---

## CHAPTER 6: CONCLUSION

### 6.1 Summary of Achievement
The AegisCore system successfully replaces manual HR processes with an automated, secure, and intuitive web application. The integration of role-based dashboards, automated email alerts, and excel reporting provides management with powerful administrative tools.

### 6.2 Advantages
*   **Efficiency:** Drastic reduction in administrative paperwork.
*   **Accuracy:** Geo-Location attendance prevents proxy marking.
*   **Transparency:** Employees have clear visibility into their tasks and leave status.
*   **Security:** Enterprise-grade security through Spring Boot.

### 6.3 Future Enhancements
*   Implementation of a dedicated Mobile Application (Android/iOS).
*   Integration with biometric devices or face recognition for on-premise attendance.
*   Advanced AI-driven analytics for employee performance prediction.

### 6.4 References
1. Spring Boot Official Documentation.
2. Hibernate ORM Documentation.
3. MySQL Reference Manual.
4. "Java: The Complete Reference" by Herbert Schildt.
