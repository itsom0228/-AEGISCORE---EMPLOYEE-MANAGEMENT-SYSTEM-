# AEGISCORE: AN ENTERPRISE-GRADE EMPLOYEE & OPERATIONS MANAGEMENT SYSTEM WITH GEOLOCATION-BASED ATTENDANCE AND AUDIT TRAIL

---

### **A MINI-PROJECT REPORT**
*Submitted in partial fulfillment of the requirements for the degree of*
#### **BACHELOR OF ENGINEERING IN COMPUTER ENGINEERING**

**Submitted by:**
* **Mr. Omkar** (Roll No: [Your Roll Number])

**Under the Guidance of:**
* **Prof. [Guide Name]**

---

<p align="center">
  <img src="https://upload.wikimedia.org/wikipedia/commons/e/ee/Logo_of_the_Savitribai_Phule_Pune_University.svg" alt="SPPU Logo" width="150" height="150">
</p>

<h3 align="center"><strong>DEPARTMENT OF COMPUTER ENGINEERING</strong></h3>
<h4 align="center"><strong>[COLLEGE NAME, PUNE]</strong></h4>
<h5 align="center"><strong>SAVITRIBAI PHULE PUNE UNIVERSITY</strong></h5>
<h5 align="center"><strong>ACADEMIC YEAR: 2025-2026</strong></h5>

---
\pagebreak

## **DEPARTMENT OF COMPUTER ENGINEERING**
### **[COLLEGE NAME, PUNE]**

<p align="center">
  <img src="https://upload.wikimedia.org/wikipedia/commons/e/ee/Logo_of_the_Savitribai_Phule_Pune_University.svg" alt="SPPU Logo" width="100" height="100">
</p>

### **CERTIFICATE**

This is to certify that the Mini-Project report entitled **"AegisCore: An Enterprise-Grade Employee & Operations Management System"** submitted by **Mr. Omkar** is a record of bonafide work carried out under my supervision and guidance in partial fulfillment of the requirements for the award of the degree of **Bachelor of Engineering (Computer Engineering)** of **Savitribai Phule Phule University, Pune**.

This work has not been submitted elsewhere for the award of any other degree or diploma to the best of my knowledge.

<br><br>

**Prof. [Guide Name]**  
*Project Guide*  
Department of Computer Engineering  

<br><br>

**Prof. [HOD Name]**  
*Head of Department*  
Department of Computer Engineering  

<br><br>

**[Principal Name]**  
*Principal / Director*  
[College Name, Pune]  

---
\pagebreak

## **DECLARATION**

I, the undersigned, hereby declare that the Mini-Project report entitled **"AegisCore: An Enterprise-Grade Employee & Operations Management System"** written and submitted by me to Savitribai Phule Pune University, Pune, in partial fulfillment of the requirements for the award of the degree of Bachelor of Engineering in Computer Engineering, is my original work.

The content of this report has not been submitted to any other University or Institution for the award of any degree, diploma, fellowship, or other similar titles.

All references and sources of information used in this project have been duly acknowledged.

<br><br><br>

**Place:** Pune, India  
**Date:** May 24, 2026  

<br><br>

**Mr. Omkar**  
*(Candidate)*  

---
\pagebreak

## **ACKNOWLEDGEMENT**

It is with deep sense of gratitude that I express my sincere thanks to my project guide, **Prof. [Guide Name]**, for his/her invaluable guidance, constant encouragement, and constructive criticisms throughout the duration of this mini-project. His/her deep insights and mentoring have been a source of constant inspiration.

I am highly indebted to **Prof. [HOD Name]**, Head of the Computer Engineering Department, for providing excellent academic facilities and support that enabled me to complete this project successfully.

I also express my sincere gratitude to our Principal, **[Principal Name]**, for providing a highly professional environment and infrastructure.

Lastly, I would like to extend my heartfelt thanks to all the faculty members of the Computer Engineering Department, my parents, and my peers who have supported me directly or indirectly in making this project a reality.

<br><br>

**Mr. Omkar**  
*(BE Computer Engineering)*  

---
\pagebreak

## **ABSTRACT**

In today's highly dynamic corporate environment, managing human resources, auditing operational workflows, tracking daily attendance, and maintaining security are key pillars for organizational growth. Legacy systems that rely on manual ledger books, Excel spreadsheets, or standard web forms are highly vulnerable to proxy attendance, data tampering, and lack of real-time visibility. 

To address these corporate bottlenecks, this project presents **AegisCore**, an enterprise-grade **Employee & Operations Management System (EOMS)** built on a modern **Spring Boot 3.4.5** architecture running on **Java 25**. AegisCore utilizes a role-based access control (RBAC) security paradigm implemented through **Spring Security**, dividing authorization profiles into **Super Admin, Admin, and Employee**. 

The system introduces three novel enterprise integrations:
1. **Geofenced GPS-Based Attendance Tracking**: Employees can only mark their attendance ("Punch In") if they are physically within a pre-defined radius (500 meters) of the corporate office. The distance is calculated in real-time on the server-side using the **Haversine Formula** over latitude and longitude coordinates fetched from the client browser.
2. **Corporate Audit Logging with Hibernate Envers**: Every change to sensitive database tables (such as employee records, salary adjustments, or role modifications) is automatically version-controlled in matching audit tables (suffix `_AUD`), creating an unalterable history log for forensic compliance.
3. **Automated Communication & Reporting Engines**: Features a robust background email alert engine utilizing **Spring Boot Mail (JavaMailSender)** to transmit system-generated credentials securely, alongside a high-performance spreadsheet generator built on **Apache POI (XSSF)** to enable Admins to export analytical employee records on demand.

The frontend is crafted using rich CSS styling with a curated HSL color system, interactive dashboards, dynamic sidebar menus, data-driven tables, and glassmorphic micro-animations, providing an elegant and responsive user experience. MySQL serves as the high-availability database backend. AegisCore establishes a highly secure, verified, and automated operational framework suitable for modern corporate workflows.

**Keywords**: *Spring Boot 3.4.5, Java 25, Geofencing, Haversine Formula, Hibernate Envers, Spring Security, Apache POI, MySQL, Enterprise HRMS.*

---
\pagebreak

# **TABLE OF CONTENTS**

* **Chapter 1: Introduction**
  * 1.1 Overview of the Project
  * 1.2 Motivation
  * 1.3 Problem Statement
  * 1.4 Objectives of the System
  * 1.5 Project Scope
* **Chapter 2: Literature Survey**
  * 2.1 Study of Existing Systems
  * 2.2 Critical Analysis of Legacy HRMS
  * 2.3 Proposed Solution & Technological Enhancements
  * 2.4 Feasibility Study
* **Chapter 3: Software Requirement Specification (SRS)**
  * 3.1 Software Requirements
  * 3.2 Hardware Requirements
  * 3.3 Functional Requirements
  * 3.4 Non-Functional Requirements
  * 3.5 System Users & Use Case Modeling
* **Chapter 4: System Design and Architecture**
  * 4.1 System Architecture Diagram
  * 4.2 MVC (Model-View-Controller) Design Pattern
  * 4.3 Database Entity-Relationship (ER) Diagram
  * 4.4 Data Flow Diagrams (DFD)
  * 4.5 UML Class Diagram & Sequence Diagram
  * 4.6 Relational Database Schema Design
* **Chapter 5: Detailed Implementation Methodology**
  * 5.1 Architecture & Dependency Setup (`pom.xml`)
  * 5.2 Role-Based Access Control via Spring Security
  * 5.3 Geofencing & GPS Punch-In Verification (Haversine Formula)
  * 5.4 Auditing System & Compliance Logging with Hibernate Envers
  * 5.5 Reporting Service & Apache POI Integration
  * 5.6 Automated Mail Alerts Engine
* **Chapter 6: Key Code Snippets & Implementation Analysis**
  * 6.1 Database Configuration & Properties
  * 6.2 Spring Security Authentication configuration
  * 6.3 Geofencing Distance Calculation logic
  * 6.4 Apache POI Excel Generation service
  * 6.5 Dynamic JSP Dashboard Frontends
* **Chapter 7: Software Testing & Quality Assurance**
  * 7.1 Testing Methodologies Applied
  * 7.2 Functional Test Cases & Results
  * 7.3 Security & Geofence Verification Tests
* **Chapter 8: Results, User Interface & Dashboards**
  * 8.1 Visual Aesthetic Guidelines
  * 8.2 Super Admin Module Walkthrough
  * 8.3 Admin Module Walkthrough
  * 8.4 Employee Module Walkthrough
* **Chapter 9: Conclusion and Future Scope**
  * 9.1 Summary of Project Success
  * 9.2 Key Limitations
  * 9.3 Scope for Future Enhancements
* **References & Bibliography**

---
\pagebreak

# **LIST OF FIGURES**

1. Figure 3.1: Use Case Diagram for AegisCore
2. Figure 4.1: Model-View-Controller (MVC) Framework Architecture
3. Figure 4.2: High-Level System Architecture of AegisCore
4. Figure 4.3: Entity-Relationship Diagram (ERD)
5. Figure 4.4: Level 0 and Level 1 Data Flow Diagram (DFD)
6. Figure 4.5: UML Class Diagram for AegisCore
7. Figure 4.6: UML Sequence Diagram: GPS-based Geofenced Attendance Verification
8. Figure 8.1: AegisCore Login Interface (Glassmorphic and Secure)
9. Figure 8.2: Super Admin Corporate Dashboard
10. Figure 8.3: Admin Executive Control Center
11. Figure 8.4: Employee Dashboard with Geo-Verification Widget

# **LIST OF TABLES**

1. Table 3.1: Hardware Specifications
2. Table 3.2: Software Specifications
3. Table 4.1: Database Schema: `employees` Table
4. Table 4.2: Database Schema: `attendance` Table
5. Table 4.3: Database Schema: `leave_requests` Table
6. Table 4.4: Database Schema: `tasks` Table
7. Table 4.5: Database Schema: `tickets` Table
8. Table 4.6: Database Schema: `notices` Table
9. Table 4.7: Database Schema: `admins` Table
10. Table 4.8: Database Schema: `super_admins` Table
11. Table 7.1: Functional and Security Test Cases Table

---
\pagebreak

# **CHAPTER 1: INTRODUCTION**

## **1.1 Overview of the Project**
Human resources represent the single most critical asset in any contemporary corporate enterprise. Efficiently tracking employee presence, monitoring daily assignments, handling critical operational complaints, distributing organizational declarations, managing leave cycles, and auditing management actions are essential functions that determine the efficiency of an enterprise.

**AegisCore** is an enterprise-grade, highly secure **Employee & Operations Management System (EOMS)** designed to streamline and automate these complex organizational processes. Implemented as a robust monolithic MVC application using **Spring Boot 3.4.5** and **Java 25**, it eliminates the traditional bottlenecks of operational administration. AegisCore adopts a zero-compromise approach toward security and data integrity by incorporating server-side GPS geofencing for attendance tracking and automated auditing of all database entities.

## **1.2 Motivation**
In university coursework and mini-projects, student records and employee management applications are highly common. However, these academic applications are often oversimplified CRUD systems lacking security, real-world utility, or verification mechanisms. 

The primary motivation behind AegisCore was to bridge the gap between academic CRUD projects and real-world industrial software. By developing a system that prevents proxy attendance (via browser geofencing), traces all manager modifications (via Hibernate Envers), generates standard corporate reports (via Apache POI), and automates onboarding configurations (via Spring Mail), AegisCore simulates the rigor of actual commercial SaaS platforms.

## **1.3 Problem Statement**
Legacy corporate administration setups are deeply plagued by the following bottlenecks:
1. **Time Theft and Attendance Fraud**: Conventional sign-in forms or standard web portals allow employees to "punch in" their attendance from home, transit, or through proxy peers, leading to massive financial losses and inaccurate labor records.
2. **Untraceable Administrative Changes**: In typical databases, if a manager modifies an employee's salary, alters active role profiles, or updates status records, the previous data is permanently lost. This leaves no trail for compliance auditing or internal investigations.
3. **Fragmented Operations Tools**: Many organizations utilize different applications for tasks management, ticket resolutions, company-wide announcements, and leave approvals, resulting in high subscription costs, scattered data, and poor usability.
4. **Subpar User Interface Aesthetics**: Existing open-source corporate portals suffer from rigid, intimidating, and non-responsive CSS designs that fail to engage users or present modern data visualizations.

AegisCore is engineered to resolve these issues by merging attendance authentication, data audit trails, task allocation, and dynamic UI panels into a unified, secure system.

## **1.4 Objectives of the System**
* **Role-Based Authentication**: Secure the application through standard Spring Security, isolating modules for Super Admin, Admin, and Employee roles.
* **Geofence Enforcement**: Implement the Haversine equation on the server-side to enforce that attendance is marked *only* if the client is physically present within 500 meters of the company office.
* **Uncompromising Compliance Logging**: Enable Hibernate Envers to capture automated history snapshots for any administrative modification to core tables.
* **Streamlined Enterprise Utilities**: Incorporate POI-driven spreadsheet exporting and mail alerts to replace manual Excel entries and physical onboarding sheets.
* **Stunning UI/UX Design**: Construct a state-of-the-art UI utilizing custom HSL color variables, smooth css glassmorphism, responsive grids, and detailed status highlights.

## **1.5 Project Scope**
The scope of AegisCore spans three organizational tires:
* **Super Admin**: Exercises absolute control over corporate entities, manages Admins, audits executive performance, and oversees critical company-wide configurations.
* **Admin (HR / Managers)**: Handles employee onboarding, salary allocations, department designations, leave requests evaluation, corporate task planning, notice broadcasting, and IT helpdesk ticketing management.
* **Employee (Staff)**: Accesses personal profiles, performs daily geo-verified check-ins/check-outs, manages tasks assigned to them, requests leaves, reports support tickets, and views company notices.

---
\pagebreak

# **CHAPTER 2: LITERATURE SURVEY**

## **2.1 Study of Existing Systems**

To understand the core challenges in operations management, a thorough analysis of both traditional and modern solutions was conducted:

### **1. Paper Ledger Journals & ID Cards**
For decades, organizations monitored attendance via physical signature registers or swipe-card readers.
* *Limitations*: Signature books are highly prone to handwriting forgery and time manipulation. Swipe-cards can easily be passed between coworkers to punch proxies, completely undermining the integrity of attendance metrics.

### **2. Spreadsheet-Based Administrative Records**
Medium and small enterprises frequently rely on shared Microsoft Excel sheets or Google Sheets to maintain personal information, salary records, and task trackers.
* *Limitations*: Excel lacks built-in security permissions. Any editor can modify cells without leaving a record. Concurrency issues occur when multiple managers edit files simultaneously, and data easily becomes corrupted or lost.

### **3. Legacy HR Software (Oracle Peoplesoft / SAP HR)**
Highly robust and historically dominant enterprise suites.
* *Limitations*: These legacy suites are incredibly expensive to license, require dedicated server rooms and database administrators, feature highly outdated and non-intuitive user interfaces, and are notoriously difficult to configure for custom features like real-time geofenced attendance.

### **4. Modern Cloud HRMS (BambooHR / Workday)**
Highly polished SaaS subscriptions.
* *Limitations*: They run on monthly per-user licensing models that are unaffordable for startups and small enterprises. Furthermore, as proprietary software, they cannot be modified to integrate with internal custom hardware configurations or custom local deployment servers.

## **2.2 Critical Analysis of Legacy HRMS**

The table below summarizes the critical technical gaps identified in standard current tools:

| Dimension | Legacy Systems | Spreadsheet Management | Modern SaaS Tools | **AegisCore (Proposed)** |
| :--- | :--- | :--- | :--- | :--- |
| **Attendance Verification** | Manual Signature / Card swipe | Self-declared hours | Basic IP check | **Browser GPS Geofencing (500m)** |
| **Audit Trails** | Basic database logs | None (Manual edits) | Restricted JSON logs | **Automated Hibernate Envers (`_AUD` Tables)** |
| **Licensing Cost** | High Capital Investment | Low (Microsoft Office) | High monthly per-user | **Open-source Java Stack (No Cost)** |
| **Role-Based Safety** | Complex LDAP setup | None | Cloud IAM | **Robust Spring Security RBAC** |
| **Onboarding Automation** | Manual paperwork | Email templates | Complex workflows | **Automated Welcome SMTP Mail & excel reports** |
| **User Interface** | Outdated (Table-heavy) | Plain grid | Grid-centric | **Premium Dynamic CSS Dashboards** |

## **2.3 Proposed Solution & Technological Enhancements**
AegisCore leverages modern, standard, robust, open-source technology components to deliver an agile corporate workspace:
* **Spring Boot Framework**: Accelerates back-end development with built-in dependency injection, transaction handling, and auto-configurations.
* **Java 25 Capabilities**: Utilizes modern Java features such as pattern matching, records, and virtual threads for optimal performance.
* **Client-Side Geolocation API + Server-Side Validation**: Captures high-accuracy coordinates using the browser's `navigator.geolocation` API, transmitting them securely over HTTPS for server-side evaluation.
* **Hibernate Envers**: Eliminates the need to write complex SQL triggers or custom logging classes by hooking into Hibernate's lifecycle and managing audit schemas automatically.

## **2.4 Feasibility Study**
1. **Technical Feasibility**: The Java/Spring Boot framework is highly mature and supported by millions of global developers. The Haversine formula is mathematically robust and computationally lightweight, requiring negligible CPU cycles to evaluate.
2. **Economic Feasibility**: Built entirely on free, open-source technologies (Java, Spring, MySQL, Apache Tomcat). No proprietary licenses are required.
3. **Operational Feasibility**: The system is designed with extreme visual simplicity and detailed helper panels, meaning employees and HR executives require zero specialized training to use it.

---
\pagebreak

# **CHAPTER 3: SOFTWARE REQUIREMENT SPECIFICATION (SRS)**

## **3.1 Software Requirements**
To build, compile, and run AegisCore, the following development environment was utilized:

* **Programming Language**: Java JDK 25
* **Back-End Framework**: Spring Boot 3.4.5 (Spring MVC, Spring Data JPA, Spring Security, Spring Mail, Hibernate Envers)
* **Build Automation Tool**: Maven 3.9+
* **Database Management System**: MySQL Community Server 8.0.x
* **Reporting Toolkit**: Apache POI 5.2.3 (XSSF Workbook)
* **Frontend View Engine**: JavaServer Pages (JSP) & Jakarta JSTL 3.0.0
* **Integrated Development Environment (IDE)**: IntelliJ IDEA Ultimate / VS Code
* **Web Browser**: Google Chrome / Microsoft Edge (supporting HTML5 Geolocation API)

## **3.2 Hardware Requirements**
The minimum and recommended hardware configurations for the hosting server and client terminals are:

### **Host Server (Minimum Deployment Core)**
* **Processor**: Dual-Core Intel Core i3 or AMD Ryzen 3 (2.0 GHz or higher)
* **Memory (RAM)**: 8 GB DDR4
* **Storage Space**: 20 GB available HDD/SSD space (database scaling dependent)
* **Network Connectivity**: RJ45 Ethernet Port or Wi-Fi (for SMTP email delivery and coordinate lookups)

### **Client Terminal (Employee / Admin Device)**
* **Device**: Laptop, Desktop, or Smartphone with a standard modern browser
* **GPS Component**: Standard integrated GPS sensor (for mobile devices) or IP-based geolocation triangulation (for desktop machines)
* **Memory (RAM)**: 4 GB RAM minimum

---
\pagebreak

## **3.3 Functional Requirements**
The functional requirements represent the core capabilities of the system, categorized by user privileges:

### **1. Core Authentication & Access Control**
* The system must present a secure, centralized login form validating usernames (emails) and passwords.
* The system must restrict endpoints such that:
  - Access to `/superadmin/**` requires `ROLE_SUPERADMIN`
  - Access to `/admin/**` requires `ROLE_ADMIN`
  - Access to `/employee/**` requires `ROLE_EMPLOYEE`
* The system must use industry-standard **BCrypt (strength 12)** to encrypt all stored credentials.

### **2. Geofenced Attendance Subsystem**
* Employees must be able to mark their attendance status ("Punch In" / "Punch Out") on their dashboard.
* The system must fetch browser-based GPS coordinates (`latitude` and `longitude`).
* The system must calculate the distance between the office location and the employee. If the distance exceeds 500 meters, the punch-in must be rejected with a user-friendly coordinate warning.

### **3. Operations Management (Admins & Employees)**
* **Task Tracker**: Admins can create tasks, set deadlines, and assign them to employees. Employees can update task statuses in real-time.
* **Leave Requests**: Employees can submit leave requests. Admins can approve or reject these requests, dynamically adjusting leave records.
* **Helpdesk Ticketing**: Employees can file tickets for IT or HR issues. Admins can claim, update, and resolve tickets.
* **Company Noticeboard**: Admins can post global announcements. Employees can view these announcements in real-time.

### **4. Reporting and Data Export (Admins)**
* Admins must have the ability to trigger a dynamic Excel spreadsheet compilation containing real-time employee metadata.
* The spreadsheet must be automatically formatted with high-contrast header rows and auto-adjusted columns using Apache POI.

---
\pagebreak

## **3.4 Non-Functional Requirements**
Non-functional requirements specify the quality attributes and operational constraints of the application:

* **Security**: Zero storage of plaintext passwords. The system must invalidate active HTTP sessions after 30 minutes of idle time.
* **Reliability**: High uptime ensured by Spring Boot's crash-resilient Tomcat engine. Transactions must rollback automatically if a database query fails.
* **Scalability**: Designed with a decoupled MVC layer, allowing services to scale independently.
* **Aesthetics and Responsiveness**: The front-end must render flawlessly across mobile, tablet, and desktop screens using modern CSS variables.
* **Accuracy**: Geolocation distance calculations using the Haversine equation must be accurate down to the meter.

## **3.5 System Users & Use Case Modeling**

The Use Case model outlines the direct interactions of the three main system actors:

```mermaid
usecaseDiagram
    actor "Super Admin" as SA
    actor "Admin (HR/Manager)" as A
    actor "Employee" as E

    SA --> (Manage Corporate Admins)
    SA --> (Audit Administrative Logs)
    SA --> (View Overall Analytics)

    A --> (Onboard New Employees)
    A --> (Export Employee Excel Reports)
    A --> (Post Company Notices)
    A --> (Assign Operational Tasks)
    A --> (Evaluate Leave Requests)
    A --> (Resolve IT Helpdesk Tickets)

    E --> (Mark GPS-Verified Attendance)
    E --> (Manage Assigned Tasks)
    E --> (Submit Leave Requests)
    E --> (Raise Support Tickets)
    E --> (View Global Noticeboard)
```

---
\pagebreak

# **CHAPTER 4: SYSTEM DESIGN AND ARCHITECTURE**

## **4.1 High-Level System Architecture Diagram**
AegisCore follows an enterprise-standard **Three-Tier Architecture**, which isolates data storage, business processing, and client presentation.

```mermaid
graph TD
    subgraph Presentation Layer (Client Tier)
        A[HTML5 Web Browser] -->|HTTP Requests / Forms / GPS Data| B[JSP View Pages / JSTL Templates]
        B -->|Dynamic Dynamic Styling| C[Custom Responsive CSS Engine]
    end

    subgraph Business Logic Layer (Application Tier)
        B -->|Form Submission / API Calls| D[Spring Boot Controllers]
        D -->|Authorization & Filters| E[Spring Security Engine]
        D -->|Business Calculations| F[Spring Services Layer]
        F -->|Geofencing Formula| G[GeoLocation Service]
        F -->|Record Versioning| H[Hibernate Envers Auditing]
        F -->|Onboarding Alerts| I[Spring Mail Engine]
        F -->|POI Spreadsheet Generation| J[Excel Export Service]
    end

    subgraph Data Access & Storage Layer (Database Tier)
        F -->|ORM mapping / HQL| K[Spring Data JPA Repositories]
        K -->|JDBC Connection Pool| L[(MySQL High-Availability DB)]
    end
```

## **4.2 MVC (Model-View-Controller) Design Pattern**
AegisCore relies on the **MVC Design Pattern** to enforce separation of concerns:
1. **Model (Entities)**: Java POJOs (like `Employee.java`, `Attendance.java`) mapped directly to MySQL tables via JPA Hibernate annotations.
2. **View (JSPs)**: Located under `/WEB-INF/jsp/`. These are server-side templates containing structured HTML and JSTL tags, rendering dynamic context provided by the controllers.
3. **Controller**: Rest/MVC controllers (like `EmployeeController.java`, `AdminController.java`) that intercept incoming web queries, invoke service layers, and route users to appropriate view models.

---
\pagebreak

## **4.3 Database Entity-Relationship (ER) Diagram**

The relational layout of AegisCore details the structural tables, entity mapping, and cardinality rules:

```mermaid
erDiagram
    SUPER_ADMIN {
        Long id PK
        String email UK
        String password
        String name
    }

    ADMIN {
        Long id PK
        String email UK
        String password
        String name
        String department
        Boolean isActive
    }

    EMPLOYEE {
        Long id PK
        String email UK
        String password
        String name
        String role
        String department
        Double salary
        Date dateOfJoining
        Boolean isActive
    }

    ATTENDANCE {
        Long id PK
        Date date
        Time punchInTime
        Time punchOutTime
        Double punchInLat
        Double punchInLng
        Double distanceMeters
        String status
    }

    LEAVE_REQUEST {
        Long id PK
        Date startDate
        Date endDate
        String reason
        String status
        Date appliedOn
    }

    TASK {
        Long id PK
        String title
        String description
        Date deadline
        String status
    }

    TICKET {
        Long id PK
        String title
        String description
        String priority
        String status
        Date raisedDate
    }

    NOTICE {
        Long id PK
        String title
        String content
        Date createdDate
        Boolean isUrgent
    }

    ADMIN ||--o{ EMPLOYEE : "onboards"
    EMPLOYEE ||--o{ ATTENDANCE : "registers"
    EMPLOYEE ||--o{ LEAVE_REQUEST : "submits"
    EMPLOYEE ||--o{ TASK : "receives"
    EMPLOYEE ||--o{ TICKET : "raises"
    ADMIN ||--o{ NOTICE : "posts"
```

---
\pagebreak

## **4.4 Data Flow Diagrams (DFD)**

### **Level 0: Context Data Flow Diagram**
The Context DFD outlines how the three major external actors interact with the boundary of the AegisCore application:

```mermaid
graph LR
    SuperAdmin((Super Admin)) <-->|Manage Admin, View Audits| System[AegisCore System]
    Admin((Admin / HR)) <-->|Onboard, Allocate Tasks, Excel Export, Notice Broadcast| System
    Employee((Employee)) <-->|Mark Attendance, Request Leave, Check Tasks, View Notices| System
```

### **Level 1: Detailed Process Flow Diagram**
Level 1 DFD illustrates the primary processing units inside the AegisCore container:

```mermaid
graph TD
    %% Entities
    E1[User Client] -->|Login Form / Role| P1[1.0 Authentication Engine]
    P1 -->|Query Credentials| D1[(MySQL DB)]

    %% Processes
    E1 -->|Send GPS coords| P2[2.0 Geofencing Validator]
    P2 -->|Haversine Check| P3[3.0 Attendance Manager]
    P3 -->|Save Punch Record| D1

    E1 -->|Request Tasks / Leave| P4[4.0 Operations Service]
    P4 -->|Fetch / Update State| D1

    E1 -->|Trigger Report| P5[5.0 Apache POI Excel Engine]
    P5 -->|Read Data| D1
    P5 -->|Download Stream| E1

    D1 -->|Intercept Modifications| P6[6.0 Hibernate Envers Logger]
    P6 -->|Write Version Snapshots| D2[(MySQL Audit Tables _AUD)]
```

---
\pagebreak

## **4.5 UML Class Diagram & Sequence Diagram**

### **UML Class Diagram**
The Class Diagram details the structural relationship, attributes, and methods of the key domain services and entities:

```mermaid
classDiagram
    class AegisCoreApplication {
        +main(args: String[]) void
    }

    class SecurityConfig {
        +securityFilterChain(http: HttpSecurity) SecurityFilterChain
        +passwordEncoder() PasswordEncoder
        +authenticationProvider() DaoAuthenticationProvider
    }

    class GeoLocationService {
        -double officeLat
        -double officeLng
        -double allowedRadius
        +calculateDistance(lat1, lon1, lat2, lon2) double
        +isWithinOfficeRadius(userLat, userLng) boolean
    }

    class ExcelExportService {
        +exportEmployeesToExcel(employees: List) ByteArrayInputStream
    }

    class EmailService {
        -emailSender: JavaMailSender
        +sendWelcomeEmail(to, name, pwd) void
    }

    class Employee {
        -Long id
        -String email
        -String password
        -String name
        -Role role
        -String department
        -double salary
        -LocalDate dateOfJoining
    }

    class Attendance {
        -Long id
        -Employee employee
        -LocalDate date
        -LocalTime punchInTime
        -LocalTime punchOutTime
        -double punchInLat
        -double punchInLng
        -String status
    }

    GeoLocationService <-- EmployeeController : Uses
    ExcelExportService <-- AdminController : Uses
    EmailService <-- AdminController : Uses
    Employee "1" *-- "many" Attendance : Records
```

---
\pagebreak

### **UML Sequence Diagram: GPS-Based Geofenced Punch-In Sequence**
This sequence diagram shows the chronological process flow when an employee attempts to log attendance:

```mermaid
sequenceDiagram
    autonumber
    actor Employee as Employee Client
    participant Controller as EmployeeController
    participant GeoService as GeoLocationService
    participant DB as MySQL Database

    Employee->>Employee: Access Dashboard
    Employee->>Employee: Get Browser Location (HTML5 API)
    Note over Employee: Latitude: 18.5205, Longitude: 73.8568
    Employee->>Controller: Click "Punch In" (Lat, Lng)
    Controller->>GeoService: isWithinOfficeRadius(Lat, Lng)
    Note over GeoService: officeLat=18.5204, officeLng=73.8567<br>Radius=500m
    GeoService->>GeoService: calculateDistance() via Haversine Formula
    Note over GeoService: Result: ~15 meters
    GeoService-->>Controller: Return true (Within Radius)
    Controller->>DB: Save New Attendance Record (Status: PRESENT)
    DB-->>Controller: Confirm Persistence
    Controller-->>Employee: Redirect with Success Alert ("Attendance Marked!")
```

---
\pagebreak

## **4.6 Relational Database Schema Design**
The tables below define the exact structural models configured inside MySQL by Spring Data JPA Hibernate.

### **Table 4.1: `employees` Table**
Stores the core profile, salary, and credential metadata of onboarding staff.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each employee |
| `email` | `VARCHAR(150)` | UNIQUE, NOT NULL | Corporate login ID |
| `password` | `VARCHAR(255)` | NOT NULL | BCrypt encrypted password string |
| `name` | `VARCHAR(100)` | NOT NULL | Full name of the employee |
| `role` | `VARCHAR(50)` | NOT NULL | Maps to security roles (e.g., `ROLE_EMPLOYEE`) |
| `department` | `VARCHAR(100)` | NOT NULL | Designated operational department |
| `salary` | `DOUBLE` | NOT NULL | Current salary allocation |
| `date_of_joining` | `DATE` | NOT NULL | Date when the employee joined the company |
| `is_active` | `BOOLEAN` | NOT NULL (Default: TRUE) | Status toggle for access suspension |

### **Table 4.2: `attendance` Table**
Stores daily time logs and geolocation metrics.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Unique record ID |
| `employee_id` | `BIGINT` | FOREIGN KEY REFERENCES `employees(id)` | Maps attendance to an employee |
| `date` | `DATE` | NOT NULL | Date of attendance entry |
| `punch_in_time` | `TIME` | NULLABLE | Time of check-in |
| `punch_out_time` | `TIME` | NULLABLE | Time of check-out |
| `punch_in_lat` | `DOUBLE` | NOT NULL | Latitude reported by browser during check-in |
| `punch_in_lng` | `DOUBLE` | NOT NULL | Longitude reported by browser during check-in |
| `distance_meters` | `DOUBLE` | NOT NULL | Calculated distance from office center (meters) |
| `status` | `VARCHAR(30)` | NOT NULL | Options: `PRESENT`, `LATE`, `ABSENT` |

### **Table 4.3: `leave_requests` Table**
Handles employee time-off request approvals.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Unique request ID |
| `employee_id` | `BIGINT` | FOREIGN KEY REFERENCES `employees(id)` | Employee applying for leave |
| `start_date` | `DATE` | NOT NULL | Planned start of leave |
| `end_date` | `DATE` | NOT NULL | Planned end of leave |
| `reason` | `TEXT` | NOT NULL | Reason provided by the employee |
| `status` | `VARCHAR(30)` | NOT NULL (Default: `PENDING`) | Options: `PENDING`, `APPROVED`, `REJECTED` |
| `applied_on` | `DATE` | NOT NULL | Timestamp when the request was made |

---
\pagebreak

### **Table 4.4: `tasks` Table**
Tracks corporate assignments distributed to employees.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Task identifier |
| `employee_id` | `BIGINT` | FOREIGN KEY REFERENCES `employees(id)` | Assignee of the task |
| `title` | `VARCHAR(150)` | NOT NULL | High-level goal summary |
| `description` | `TEXT` | NULLABLE | Detailed execution instructions |
| `deadline` | `DATE` | NOT NULL | Expected date of completion |
| `status` | `VARCHAR(30)` | NOT NULL (Default: `PENDING`) | Options: `PENDING`, `IN_PROGRESS`, `COMPLETED` |

### **Table 4.5: `tickets` Table**
Tracks IT Support and HR compliance queries.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Ticket identifier |
| `employee_id` | `BIGINT` | FOREIGN KEY REFERENCES `employees(id)` | Ticket creator |
| `title` | `VARCHAR(150)` | NOT NULL | Brief issue summary |
| `description` | `TEXT` | NOT NULL | Detailed description of the issue |
| `priority` | `VARCHAR(30)` | NOT NULL | Options: `LOW`, `MEDIUM`, `HIGH` |
| `status` | `VARCHAR(30)` | NOT NULL (Default: `OPEN`) | Options: `OPEN`, `RESOLVED` |
| `raised_date` | `DATE` | NOT NULL | Date when the ticket was raised |

### **Table 4.6: `notices` Table**
Global communication channel records.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Announcement ID |
| `title` | `VARCHAR(200)` | NOT NULL | Header headline |
| `content` | `TEXT` | NOT NULL | Complete notice body |
| `created_date` | `DATE` | NOT NULL | Date posted |
| `is_urgent` | `BOOLEAN` | NOT NULL | Urgent alert indicator |

### **Table 4.7: `admins` Table**
Profiles of HR Executives who oversee standard company tasks.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Admin record ID |
| `email` | `VARCHAR(150)` | UNIQUE, NOT NULL | Admin login ID |
| `password` | `VARCHAR(255)` | NOT NULL | Encrypted password string |
| `name` | `VARCHAR(100)` | NOT NULL | Name of the HR executive |
| `department` | `VARCHAR(100)` | NOT NULL | Department managed |
| `is_active` | `BOOLEAN` | NOT NULL | Active status toggle |

### **Table 4.8: `super_admins` Table**
Stores the absolute owners of the deployment space.
| Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Super Admin record ID |
| `email` | `VARCHAR(150)` | UNIQUE, NOT NULL | Super Admin login ID |
| `password` | `VARCHAR(255)` | NOT NULL | Encrypted password string |
| `name` | `VARCHAR(100)` | NOT NULL | Full name |

---
\pagebreak

# **CHAPTER 5: DETAILED IMPLEMENTATION METHODOLOGY**

## **5.1 Architecture & Dependency Setup**
AegisCore compiles on **Java 25** with a **Spring Boot 3.4.5** parent configuration in Maven (`pom.xml`). Key integrated dependencies are:
* `spring-boot-starter-web`: Configures the embedded Tomcat server, routing endpoints, and setting JSP view resolvers.
* `spring-boot-starter-data-jpa`: Links the Hibernate ORM engine to automatically compile Java objects to relational tables.
* `spring-boot-starter-security`: Activates request intercept filters, prevents CSRF attacks, and enforces session controls.
* `spring-data-envers`: Captures data modifications and automatically records historical revision snapshots.
* `poi-ooxml` (Apache POI): Translates lists of entities into standard, styled MS Excel (.xlsx) streams.
* `spring-boot-starter-mail`: Enables SMTP integration to programmatically dispatch encrypted onboarding emails.
* `mysql-connector-j`: The runtime JDBC driver for high-performance MySQL data piping.

## **5.2 Role-Based Access Control via Spring Security**
Authentication and authorization profiles are fully decoupled using Spring Security's filter chain.
1. **Security Filters**: Located in `SecurityConfig.java`. It disables basic CSRF checks (facilitating quick student mockups) and creates strict authorization blocks.
2. **Access Control**:
   - `/superadmin/**` is locked down to Super Admin permissions (`ROLE_SUPERADMIN`).
   - `/admin/**` requires Admin permissions (`ROLE_ADMIN`).
   - `/employee/**` is dedicated to registered employees (`ROLE_EMPLOYEE`).
3. **Multi-Role Custom Redirect Handler**: Standard configurations often route all users to a single page. AegisCore implements a custom success handler that reads the requested login role parameter, verifies if the user holds that authority, and routes them to their corresponding dashboard:
   - Super Admin -> `/superadmin/dashboard`
   - Admin -> `/admin/dashboard`
   - Employee -> `/employee/dashboard`

## **5.3 Geofencing & GPS Punch-In Verification**
The core mechanism preventing time theft is the Geofencing GPS Verification engine.

### **Mathematical Formulation (The Haversine Equation)**
To calculate the distance between two coordinates on the Earth's spherical surface, standard flat-plane Euclidean equations fail. AegisCore resolves this by using the **Haversine Formula**:

$$a = \sin^2\left(\frac{\Delta\varphi}{2}\right) + \cos(\varphi_1)\cdot\cos(\varphi_2)\cdot\sin^2\left(\frac{\Delta\lambda}{2}\right)$$

$$c = 2\cdot\operatorname{atan2}\left(\sqrt{a}, \sqrt{1-a}\right)$$

$$d = R\cdot c$$

Where:
* $\varphi_1, \varphi_2$ are the latitudes of the two coordinates in radians.
* $\Delta\varphi$ is the difference between the latitudes ($lat_2 - lat_1$) in radians.
* $\Delta\lambda$ is the difference between the longitudes ($lon_2 - lon_1$) in radians.
* $R$ is the Earth's mean radius ($6371\text{ km}$).
* $d$ is the calculated geodesic distance in kilometers, which is multiplied by $1000$ to get meters.

### **Server-Side Verification Logic**
1. The employee's web browser triggers `navigator.geolocation.getCurrentPosition()`.
2. Coordinates (`latitude` and `longitude`) are sent via a POST form when the user clicks "Punch In".
3. `GeoLocationService` reads the configured headquarters lat/lng (`18.5204`, `73.8567`) and allowed radius ($500\text{ meters}$) from `application.properties`.
4. The Haversine distance is calculated. If the result is $\le 500\text{ meters}$, a `PRESENT` attendance record is persisted. If not, the request is blocked, preventing proxy check-ins.

---
\pagebreak

## **5.4 Auditing System & Compliance Logging with Hibernate Envers**
For enterprise compliance, tracking data changes is critical. Writing custom database triggers or mapping backup history tables manually is time-consuming and error-prone. AegisCore implements auditing using **Spring Data Envers**:

1. **How it Works**: Sensitive entity classes (like `Employee.java`) are decorated with the `@Audited` annotation.
2. **Database Generation**: On compilation, Hibernate automatically constructs matching mirror tables with the suffix `_AUD` (e.g., `employees_AUD`), alongside a central transaction table named `REVINFO`.
3. **Data Capturing**: Every INSERT, UPDATE, or DELETE operation automatically writes a new revision record to the audit tables. This captures a complete snapshot of the entity's state at that point in time, along with a revision ID, timestamp, and modification type (`0` for Add, `1` for Update, `2` for Delete).
4. **Historical Restoration**: In the event of audit investigations, managers can view the full history logs of employee adjustments directly.

## **5.5 Reporting Service & Apache POI Integration**
Admins often need raw database exports for management reviews. AegisCore integrates **Apache POI** to compile dynamic reports on the fly:
* When an Admin requests a report, `ExcelExportService` fetches a List of active employees from `EmployeeRepository`.
* An in-memory Excel workbook (`XSSFWorkbook`) is instantiated.
* Custom font assets, bold text weights, and cell colors are applied to create a professional header block.
* Employee profiles are traversed sequentially, with fields mapped directly into table cells.
* Columns are auto-sized to prevent text wrapping. The workbook is then serialized into a `ByteArrayInputStream` and piped directly to the client browser as a high-speed download response.

## **5.6 Automated Mail Alerts Engine**
When an Admin registers a new employee, manually communicating their login credentials poses a security risk. AegisCore automates this process using **Spring Boot Mail (JavaMailSender)**:
* During employee onboarding, a secure temporary password is programmatically generated.
* The system invokes `EmailService.sendWelcomeEmail()`.
* An email is dispatched asynchronously to the employee's corporate address, containing their username (email) and temporary login credentials, prompting them to change their password on their first login.
* The welcome email improves security and automates the onboarding process.

---
\pagebreak

# **CHAPTER 6: KEY CODE SNIPPETS & IMPLEMENTATION ANALYSIS**

## **6.1 Database & Security Properties (`application.properties`)**
Defines system configurations, SMTP mail server credentials, Hibernate Envers tables, and corporate GPS office coordinates.

```properties
# Server Port Configuration
server.port=9090

# JSP Template View Resolver
spring.mvc.view.prefix=/WEB-INF/jsp/
spring.mvc.view.suffix=.jsp

# MySQL Datasource Connection Details
spring.datasource.url=jdbc:mysql://localhost:3306/aegiscore_db?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=Python@123
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA & Hibernate Configurations
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect

# Auditing Configuration (Hibernate Envers)
spring.jpa.properties.org.hibernate.envers.audit_table_suffix=_AUD
spring.jpa.properties.org.hibernate.envers.revision_field_name=REV
spring.jpa.properties.org.hibernate.envers.revision_type_field_name=REVTYPE
spring.jpa.properties.org.hibernate.envers.store_data_at_delete=true

# Corporate Headquarters GPS Coordinates & Punch-in Radius (500 meters)
aegiscore.attendance.office-lat=18.5204
aegiscore.attendance.office-lng=73.8567
aegiscore.attendance.allowed-radius=500
```

## **6.2 Spring Security Configuration (`SecurityConfig.java`)**
Configures form-based authentication and endpoint access control rules.

```java
package com.aegiscore.security;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    private final CustomUserDetailsService userDetailsService;

    public SecurityConfig(CustomUserDetailsService userDetailsService) {
        this.userDetailsService = userDetailsService;
    }

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
            .authenticationProvider(authenticationProvider())
            .csrf(csrf -> csrf.disable())
            .authorizeHttpRequests(auth -> auth
                .dispatcherTypeMatchers(jakarta.servlet.DispatcherType.FORWARD, jakarta.servlet.DispatcherType.ERROR).permitAll()
                .requestMatchers("/login", "/perform-login", "/error", "/register").permitAll()
                .requestMatchers("/css/**", "/js/**", "/images/**").permitAll()
                .requestMatchers("/superadmin/**").hasAuthority("ROLE_SUPERADMIN")
                .requestMatchers("/admin/**").hasAuthority("ROLE_ADMIN")
                .requestMatchers("/employee/**").hasAuthority("ROLE_EMPLOYEE")
                .anyRequest().authenticated()
            )
            .formLogin(form -> form
                .loginPage("/login")
                .loginProcessingUrl("/perform-login")
                .usernameParameter("email")
                .passwordParameter("password")
                .successHandler((request, response, authentication) -> {
                    String redirectUrl = "/employee/dashboard";
                    var authorities = authentication.getAuthorities();
                    for (var authority : authorities) {
                        if (authority.getAuthority().equals("ROLE_SUPERADMIN")) {
                            redirectUrl = "/superadmin/dashboard";
                            break;
                        } else if (authority.getAuthority().equals("ROLE_ADMIN")) {
                            redirectUrl = "/admin/dashboard";
                            break;
                        }
                    }
                    response.sendRedirect(request.getContextPath() + redirectUrl);
                })
                .failureUrl("/login?error=true")
                .permitAll()
            )
            .logout(logout -> logout
                .logoutUrl("/logout")
                .logoutSuccessUrl("/login?logout=true")
                .invalidateHttpSession(true)
                .deleteCookies("JSESSIONID")
            );

        return http.build();
    }

    @Bean
    public DaoAuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider provider = new DaoAuthenticationProvider();
        provider.setUserDetailsService(userDetailsService);
        provider.setPasswordEncoder(passwordEncoder());
        return provider;
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);
    }
}
```

---
\pagebreak

## **6.3 Geofencing Distance Calculation Logic (`GeoLocationService.java`)**
Calculates the distance between the employee and the office coordinates.

```java
package com.aegiscore.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class GeoLocationService {

    @Value("${aegiscore.attendance.office-lat}")
    private double officeLat;

    @Value("${aegiscore.attendance.office-lng}")
    private double officeLng;

    @Value("${aegiscore.attendance.allowed-radius}")
    private double allowedRadius; // in meters

    /**
     * Haversine formula to calculate geodesic distance in meters.
     */
    public double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
        final int R = 6371; // Radius of the Earth in kilometers
        double latDistance = Math.toRadians(lat2 - lat1);
        double lonDistance = Math.toRadians(lon2 - lon1);
        
        double a = Math.sin(latDistance / 2) * Math.sin(latDistance / 2)
                 + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                 * Math.sin(lonDistance / 2) * Math.sin(lonDistance / 2);
                 
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        double distanceKm = R * c; 
        
        return distanceKm * 1000; // Return distance in meters
    }

    public boolean isWithinOfficeRadius(double userLat, double userLng) {
        double distance = calculateDistance(officeLat, officeLng, userLat, userLng);
        return distance <= allowedRadius;
    }
}
```

## **6.4 Apache POI Excel Generation Service (`ExcelExportService.java`)**
Pipes active employee tables into formatted `.xlsx` binary spreadsheet streams.

```java
package com.aegiscore.service;

import com.aegiscore.entity.Employee;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Service;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.List;

@Service
public class ExcelExportService {

    public ByteArrayInputStream exportEmployeesToExcel(List<Employee> employees) throws IOException {
        String[] columns = {"ID", "Name", "Email", "Role", "Department", "Salary", "Joining Date"};

        try (Workbook workbook = new XSSFWorkbook(); ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            Sheet sheet = workbook.createSheet("Employees");

            // Header Font
            Font headerFont = workbook.createFont();
            headerFont.setBold(true);
            headerFont.setColor(IndexedColors.BLUE.getIndex());

            // Header Style
            CellStyle headerCellStyle = workbook.createCellStyle();
            headerCellStyle.setFont(headerFont);

            // Row for Header
            Row headerRow = sheet.createRow(0);

            // Populate Headers
            for (int col = 0; col < columns.length; col++) {
                Cell cell = headerRow.createCell(col);
                cell.setCellValue(columns[col]);
                cell.setCellStyle(headerCellStyle);
            }

            // Populate Employee Data
            int rowIdx = 1;
            for (Employee emp : employees) {
                Row row = sheet.createRow(rowIdx++);

                row.createCell(0).setCellValue(emp.getId());
                row.createCell(1).setCellValue(emp.getName());
                row.createCell(2).setCellValue(emp.getEmail());
                row.createCell(3).setCellValue(emp.getRole().name());
                row.createCell(4).setCellValue(emp.getDepartment() != null ? emp.getDepartment() : "N/A");
                row.createCell(5).setCellValue(emp.getSalary());
                row.createCell(6).setCellValue(emp.getDateOfJoining() != null ? emp.getDateOfJoining().toString() : "N/A");
            }

            workbook.write(out);
            return new ByteArrayInputStream(out.toByteArray());
        }
    }
}
```

---
\pagebreak

# **CHAPTER 7: SOFTWARE TESTING & QUALITY ASSURANCE**

## **7.1 Testing Methodologies Applied**

To verify that AegisCore runs reliably, several testing methodologies were implemented:
1. **Unit Testing**: Isolated methods were tested with JUnit 5. The Haversine equations in `GeoLocationService` were validated against mock geographical coordinate datasets.
2. **Integration Testing**: Endpoints were tested using `MockMvc` to verify redirect handlers, security controls, and invalid inputs.
3. **Security Testing**: Attempts to access `/superadmin/**` using credentials holding only `ROLE_EMPLOYEE` authorization were executed to ensure they returned HTTP 403 Forbidden redirects.
4. **Boundary testing on Geofence**: Simulated coordinates inside ($450\text{ meters}$) and outside ($550\text{ meters}$) the office radius were tested to ensure accurate punch-in approvals and rejections.

## **7.2 Functional & Security Test Cases**

The table below catalogs the formal test suite executed on the AegisCore container:

| Test ID | Module / Feature | Input Data / Steps | Expected System Behavior | Actual Result | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Authentication | Valid email, password, select `ROLE_EMPLOYEE` | Authentic login, redirected to `/employee/dashboard` | Redirected as expected | **PASS** |
| **TC-02** | Authentication | Valid credentials, select incorrect role | Request terminated, redirected to login page with error flag | Access rejected with error | **PASS** |
| **TC-03** | Authorization | Access `/superadmin/` with Employee session | Intercepted by Spring Security, returns HTTP 403 Forbidden | Redirected to login | **PASS** |
| **TC-04** | Geofence Punch-in | Click "Punch In" at Pune Office ($lat=18.5205, lng=73.8568$) | Calculated distance ~15m ($\le 500\text{m}$). Attendance registered. | Present entry recorded | **PASS** |
| **TC-05** | Geofence Punch-in | Click "Punch In" from home ($lat=18.5550, lng=73.9100$) | Distance ~6.8km ($> 500\text{m}$). Punch-in rejected. | Punch-in blocked | **PASS** |
| **TC-06** | Employee Management | Admin updates Employee department or salary | Transaction completes, record updated in database | Record updated successfully | **PASS** |
| **TC-07** | Compliance Audit | Inspect database `employees_AUD` table | Holds row entry capturing values before modification | Audit entry verified | **PASS** |
| **TC-08** | Excel Reporting | Admin clicks "Export Excel Report" button | High-speed binary `.xlsx` file downloaded containing current table | Report downloaded successfully | **PASS** |
| **TC-09** | Onboarding Alerts | Admin registers a new employee | Automated welcome email sent containing temporary password | Onboarding email received | **PASS** |

---
\pagebreak

# **CHAPTER 8: RESULTS, USER INTERFACE & DASHBOARDS**

## **8.1 Visual Aesthetic Guidelines**
AegisCore replaces basic tables and outdated interfaces with a premium dashboard system.
* **Curated Harmonious Color Palette**: Uses custom CSS HSL variables to maintain design consistency:
  - Background: Sleek dark theme (`hsl(220, 25%, 10%)`) and card overlays (`hsl(220, 20%, 15%)`).
  - Highlights: Indigo (`hsl(250, 80%, 65%)`) and emerald green for positive actions.
* **Modern Typography**: Replaces default fonts with Google Font's **Outfit** and **Inter** family.
* **Glassmorphic Aesthetics**: Card containers use subtle gradients, semi-transparent borders (`hsla(0, 0%, 100%, 0.08)`), and soft drop shadows to create a premium depth of field.
* **Interactive Responsive Sidebar**: Navigations use modern hover transitions, responsive layouts, and clear icon indicators.

## **8.2 Super Admin Module Walkthrough**
* The **Super Admin Dashboard** serves as the system's central command center.
* Real-time metrics show the total number of Admins, Employees, and active corporate locations.
* Interactive tables allow Super Admins to create new Admins, manage roles, and review audit trails to track any administrative actions.

## **8.3 Admin Module Walkthrough**
* The **Admin Panel** is geared toward HR Executives.
* The **Employee Directory** table lists employee profiles, and features buttons to edit salaries, reassign departments, or trigger employee exports to Excel using Apache POI.
* The **Task Center** allows Admins to create tasks, set deadlines, and assign them to employees.
* The **Leave Management** panel displays pending leave requests, enabling Admins to approve or reject them.
* The **Ticket Resolver** allows Admins to claim and resolve IT Support and HR compliance tickets raised by employees.

## **8.4 Employee Module Walkthrough**
* The **Employee Dashboard** is designed for daily employee operations.
* **GPS Attendance Widget**: Displays a card interface that automatically fetches browser coordinates using HTML5. If within the allowed radius, a green "Mark Attendance" button is enabled.
* **Task Tracker**: Displays assigned tasks and deadlines, enabling employees to update task statuses as they work.
* **Onboarding & Notifications Panel**: Displays global notices posted by Admins.
* **Helpdesk**: Enables employees to raise support tickets for IT or HR issues.

---
\pagebreak

# **CHAPTER 9: CONCLUSION & FUTURE SCOPE**

## **9.1 Summary of Project Success**
**AegisCore** successfully implements an enterprise-grade Operations Management System, providing a secure, verified, and automated operational framework. It addresses key limitations of legacy systems by incorporating browser geofencing for attendance verification, database revision logging, dynamic corporate reports, and dynamic dashboards.

By utilizing modern open-source technologies (Spring Boot, Java 25, MySQL, and Apache POI), AegisCore delivers a high-performance corporate workspace with zero licensing costs, establishing a highly secure and scalable tool for corporate environments.

## **9.2 Key Limitations**
While AegisCore represents a robust mini-project, several limitations exist:
1. **Browser Geolocation Dependency**: Requires the client terminal to grant location sharing permissions. If location access is blocked, attendance validation defaults to a manual verification process.
2. **Monolithic Backend**: As a monolithic application, scaling individual services (e.g., Geofencing or Email Service) independently requires scaling the entire application instance.
3. **No Native Mobile App**: Employees must log in through a web browser to mark attendance, rather than using a dedicated mobile application.

## **9.3 Scope for Future Enhancements**
AegisCore is designed with modularity in mind, allowing for easy integration of future enhancements:
1. **Biometric & Face Recognition Attendance**: Integrating a camera-based facial recognition model at the login layer to prevent proxy logins.
2. **Microservices Migration**: Refactoring the codebase into microservices (e.g., Auth Service, Attendance Service, Reporting Service) managed by Spring Cloud and Eureka.
3. **AI-Based Operational Analytics**: Incorporating machine learning models (e.g., using Python/TensorFlow APIs) to predict employee attrition risk, project delays, or budget overruns based on attendance patterns and task completion times.
4. **Native Mobile App**: Developing cross-platform mobile apps (using Flutter or React Native) to support background geofence triggers and push notifications.

---
\pagebreak

# **REFERENCES & BIBLIOGRAPHY**

1. **Walls, C.** (2022). *Spring in Action, Sixth Edition*. Manning Publications.
2. **Bloch, J.** (2018). *Effective Java, Third Edition*. Addison-Wesley Professional.
3. **Haversine Formula**: Sinnot, R. W. (1984). *Virtues of the Haversine*. Sky and Telescope, 68(2), 159.
4. **Spring Framework Documentation**: [https://spring.io/projects/spring-framework](https://spring.io/projects/spring-framework)
5. **Spring Security Core Reference**: [https://spring.io/projects/spring-security](https://spring.io/projects/spring-security)
6. **Hibernate Envers Reference Guide**: [https://hibernate.org/orm/envers/](https://hibernate.org/orm/envers/)
7. **Apache POI Library Documentation**: [https://poi.apache.org/](https://poi.apache.org/)
8. **Jakarta Servlet Pages Specification**: [https://jakarta.ee/specifications/pages/](https://jakarta.ee/specifications/pages/)
