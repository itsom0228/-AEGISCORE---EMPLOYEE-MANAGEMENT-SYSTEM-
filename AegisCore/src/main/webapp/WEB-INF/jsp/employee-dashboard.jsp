<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AegisCore - Employee Workspace</title>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root {
            --bg-grad-light: #f8fafc;
            --glass-bg-light: rgba(255, 255, 255, 0.7);
            --glass-border-light: rgba(255, 255, 255, 0.9);
            --text-light: #1e293b;
            --sidebar-light: #ffffff;
            
            --bg-grad-dark: #0f172a;
            --glass-bg-dark: rgba(30, 41, 59, 0.6);
            --glass-border-dark: rgba(255, 255, 255, 0.1);
            --text-dark: #f8fafc;
            --sidebar-dark: #1e293b;
            
            --primary: #6366f1;
            --accent: #ec4899;
            --success: #10b981;
            --danger: #ef4444;
            --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: var(--bg-grad-light);
            color: var(--text-light);
            transition: all 0.3s ease;
            min-height: 100vh;
            display: flex;
            overflow: hidden;
        }

        body.dark-mode {
            background: var(--bg-grad-dark);
            color: var(--text-dark);
        }

        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background: var(--sidebar-light);
            border-right: 1px solid rgba(0,0,0,0.05);
            display: flex;
            flex-direction: column;
            transition: background 0.3s;
            z-index: 10;
        }
        body.dark-mode .sidebar {
            background: var(--sidebar-dark);
            border-right: 1px solid var(--glass-border-dark);
        }
        .sidebar-header {
            padding: 2rem 1.5rem;
            text-align: center;
        }
        .logo {
            font-family: 'Orbitron', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }
        .logo img {
            height: 35px;
            width: auto;
            border-radius: 8px;
            filter: drop-shadow(0 0 5px rgba(99, 102, 241, 0.4));
        }
        .nav-links {
            list-style: none;
            padding: 0;
            margin: 0;
            flex-grow: 1;
        }
        .nav-link {
            padding: 1rem 1.5rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            color: var(--text-light);
            text-decoration: none;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            border-left: 3px solid transparent;
        }
        body.dark-mode .nav-link { color: var(--text-dark); }
        .nav-link:hover, .nav-link.active {
            background: rgba(99, 102, 241, 0.1);
            color: var(--primary);
            border-left-color: var(--primary);
        }

        /* Main Content Area */
        .main-wrapper {
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            height: 100vh;
            overflow-y: auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
            background: var(--glass-bg-light);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        body.dark-mode .header {
            background: var(--glass-bg-dark);
            border-bottom: 1px solid var(--glass-border-dark);
        }

        .controls {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .btn {
            padding: 0.6rem 1.2rem;
            border-radius: 8px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
        }
        .btn-primary { background: var(--primary); color: white; }
        .btn-success { background: var(--success); color: white; }
        .btn-danger { background: var(--danger); color: white; }
        .btn-accent { background: var(--accent); color: white; }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 4px 12px rgba(0,0,0,0.15); }
        .btn:disabled { opacity: 0.5; cursor: not-allowed; transform: none; }

        .theme-toggle {
            background: transparent;
            border: 2px solid var(--primary);
            color: var(--primary);
            border-radius: 50%;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s;
        }
        body.dark-mode .theme-toggle { color: var(--text-dark); border-color: var(--accent); }

        /* Dashboard Content */
        .container {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
            width: 100%;
            box-sizing: border-box;
        }
        
        .tab-content { display: none; animation: fadeIn 0.3s ease; }
        .tab-content.active { display: block; }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

        .glass-card {
            background: var(--glass-bg-light);
            backdrop-filter: blur(16px);
            border: 1px solid var(--glass-border-light);
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            padding: 1.5rem;
            margin-bottom: 1.5rem;
        }
        body.dark-mode .glass-card {
            background: var(--glass-bg-dark);
            border-color: var(--glass-border-dark);
        }

        .id-card { display: flex; align-items: center; gap: 2rem; }
        .id-photo {
            width: 100px; height: 100px; border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; color: white;
            box-shadow: 0 4px 15px rgba(99, 102, 241, 0.4);
        }
        .id-details h2 { margin: 0 0 0.5rem 0; font-size: 1.8rem; }
        .id-details p { margin: 0.2rem 0; opacity: 0.8; font-size: 0.95rem; }

        table { width: 100%; border-collapse: collapse; margin-top: 1rem; }
        th, td { padding: 1rem; text-align: left; border-bottom: 1px solid rgba(128, 128, 128, 0.2); }
        th { font-weight: 600; color: var(--primary); }

        .badge { padding: 0.3rem 0.8rem; border-radius: 20px; font-size: 0.8rem; font-weight: 600; }
        .badge.PENDING { background: rgba(245, 158, 11, 0.2); color: #d97706; }
        .badge.APPROVED { background: rgba(16, 185, 129, 0.2); color: #059669; }
        .badge.REJECTED { background: rgba(239, 68, 68, 0.2); color: #dc2626; }
        .badge.OPEN { background: rgba(59, 130, 246, 0.2); color: #2563eb; }
        .badge.RESOLVED { background: rgba(16, 185, 129, 0.2); color: #059669; }

        input, select, textarea {
            width: 100%; padding: 0.8rem; margin-bottom: 1rem;
            background: rgba(255, 255, 255, 0.1); border: 1px solid rgba(128, 128, 128, 0.3);
            border-radius: 8px; color: inherit; box-sizing: border-box;
        }
        body.dark-mode input, body.dark-mode select, body.dark-mode textarea { background: rgba(0, 0, 0, 0.2); }

        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; }
        
        .punch-time { font-family: 'Orbitron', monospace; font-size: 2.5rem; color: var(--accent); margin: 1rem 0; }
        
        .notice-item { padding: 1rem; border-left: 4px solid var(--accent); background: rgba(236, 72, 153, 0.05); margin-bottom: 1rem; border-radius: 0 8px 8px 0; }
        .task-item { display: flex; align-items: center; justify-content: space-between; padding: 0.8rem; background: rgba(0,0,0,0.03); border-radius: 8px; margin-bottom: 0.5rem; }
        body.dark-mode .task-item { background: rgba(255,255,255,0.05); }
    </style>
</head>
<body>

    <!-- Sidebar Navigation -->
    <div class="sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo">
                AegisCore
            </div>
            <div style="font-size: 0.8rem; opacity: 0.7; margin-top:5px;">Employee Workspace</div>
        </div>
        <ul class="nav-links">
            <li><a class="nav-link active" onclick="switchTab('profile', this)"><i class="fas fa-user"></i> My Profile</a></li>
            <li><a class="nav-link" onclick="switchTab('tasks', this)"><i class="fas fa-tasks"></i> My Tasks</a></li>
            <li><a class="nav-link" onclick="switchTab('leaves', this)"><i class="fas fa-calendar-times"></i> Leave Requests</a></li>
            <li><a class="nav-link" onclick="switchTab('helpdesk', this)"><i class="fas fa-headset"></i> IT Helpdesk</a></li>
        </ul>
        <div style="padding: 1.5rem;">
            <div style="font-size: 0.8rem; opacity: 0.7; text-align:center;">User: <br><b>${employee.name}</b></div>
        </div>
    </div>

    <!-- Main Content Area -->
    <div class="main-wrapper">
        <div class="header">
            <h3><span id="pageTitle" style="opacity: 0.8; font-weight:400;">My Profile</span></h3>
            <div class="controls">
                <button class="theme-toggle" onclick="toggleTheme()" id="themeBtn"><i class="fas fa-moon"></i></button>
                <form action="${pageContext.request.contextPath}/logout" method="post" style="margin:0;">
                    <button type="submit" class="btn btn-danger"><i class="fas fa-sign-out-alt"></i> Logout</button>
                </form>
            </div>
        </div>

        <div class="container">
            <c:if test="${not empty success}">
                <div class="glass-card" style="background: rgba(16, 185, 129, 0.2); border-color: #10b981; color: #059669; padding: 1rem;">
                    <i class="fas fa-check-circle"></i> ${success}
                </div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="glass-card" style="background: rgba(239, 68, 68, 0.2); border-color: #ef4444; color: #dc2626; padding: 1rem;">
                    <i class="fas fa-exclamation-triangle"></i> ${error}
                </div>
            </c:if>

            <!-- TAB: MY PROFILE (HOME) -->
            <div id="tab-profile" class="tab-content active">
                
                <!-- PROFILE VIEW SECTION -->
                <div id="profile-view-section">
                    <div style="display: flex; justify-content: flex-end; margin-bottom: 1rem;">
                        <button class="btn btn-primary" onclick="toggleEditProfile()"><i class="fas fa-edit"></i> Edit Profile</button>
                    </div>
                
                    <!-- Identity Card -->
                    <div class="glass-card id-card">
                        <div class="id-photo">
                            <i class="fas fa-user-circle"></i>
                        </div>
                        <div class="id-details">
                            <h2>${employee.name} <i class="fas fa-check-circle" style="color: var(--success); font-size: 1rem;"></i></h2>
                            <p><i class="fas fa-id-badge"></i> EMP-${employee.id}</p>
                            <p><i class="fas fa-envelope"></i> ${employee.email}</p>
                            <p><i class="fas fa-briefcase"></i> Dept: ${employee.department != null ? employee.department : 'General'}</p>
                            <p><i class="fas fa-calendar-alt"></i> Joined: ${employee.dateOfJoining}</p>
                            <p><i class="fas fa-phone"></i> Phone: ${employee.phone != null ? employee.phone : 'Not set'}</p>
                            <p><i class="fas fa-birthday-cake"></i> DOB: ${employee.dob != null ? employee.dob : 'Not set'}</p>
                            <p><i class="fas fa-venus-mars"></i> Gender: ${employee.gender != null ? employee.gender : 'Not set'}</p>
                        </div>
                    </div>
                    
                    <div class="grid-2">
                        <!-- Attendance -->
                        <div class="glass-card" style="text-align: center;">
                            <h3><i class="fas fa-fingerprint"></i> Daily Attendance</h3>
                            <div class="punch-time" id="clock">00:00:00</div>
                            <p style="font-size: 0.8rem; opacity: 0.7;">Location required to punch in within 500m of office.</p>
                            <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 1rem;">
                                <form id="punchForm" action="${pageContext.request.contextPath}/employee/punch" method="post">
                                    <input type="hidden" name="action" id="punchAction">
                                    <input type="hidden" name="lat" id="punchLat">
                                    <input type="hidden" name="lng" id="punchLng">
                                    <button type="button" class="btn btn-success" ${punchedIn ? 'disabled' : ''} onclick="submitPunch('in')"><i class="fas fa-sign-in-alt"></i> Punch In</button>
                                    <button type="button" class="btn btn-danger" ${punchedOut || !punchedIn ? 'disabled' : ''} onclick="submitPunch('out')"><i class="fas fa-sign-out-alt"></i> Punch Out</button>
                                </form>
                            </div>
                        </div>
                        
                        <!-- Notice Board -->
                        <div class="glass-card" style="max-height: 280px; overflow-y: auto;">
                            <h3><i class="fas fa-bullhorn"></i> Company Notices</h3>
                            <c:if test="${empty notices}"><p style="opacity:0.6">No recent notices.</p></c:if>
                            <c:forEach items="${notices}" var="notice">
                                <div class="notice-item">
                                    <div style="font-size: 0.75rem; opacity: 0.7; margin-bottom: 0.3rem;">${notice.publishedDate}</div>
                                    <div>${notice.content}</div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
                
                <!-- PROFILE EDIT SECTION -->
                <div id="profile-edit-section" style="display: none;">
                    <div class="glass-card" style="max-width: 600px; margin: 0 auto;">
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                            <h3 style="margin: 0;"><i class="fas fa-user-edit"></i> Edit Profile</h3>
                            <button class="btn btn-danger" onclick="toggleEditProfile()"><i class="fas fa-times"></i> Cancel</button>
                        </div>
                        <form action="${pageContext.request.contextPath}/employee/edit-profile" method="post">
                            <label>Employee ID (Uneditable)</label>
                            <input type="text" value="EMP-${employee.id}" disabled readonly style="opacity: 0.6; cursor: not-allowed;">

                            <label>Email (Uneditable)</label>
                            <input type="email" value="${employee.email}" disabled readonly style="opacity: 0.6; cursor: not-allowed;">
                            
                            <label>Full Name</label>
                            <input type="text" name="name" value="${employee.name}" required>
                            
                            <label>Phone Number</label>
                            <input type="text" name="phone" value="${employee.phone}">
                            
                            <label>Date of Birth</label>
                            <input type="date" name="dob" value="${employee.dob}">
                            
                            <label>Gender</label>
                            <select name="gender">
                                <option value="" ${employee.gender == null ? 'selected' : ''}>Select Gender</option>
                                <option value="Male" ${employee.gender == 'Male' ? 'selected' : ''}>Male</option>
                                <option value="Female" ${employee.gender == 'Female' ? 'selected' : ''}>Female</option>
                                <option value="Other" ${employee.gender == 'Other' ? 'selected' : ''}>Other</option>
                            </select>
                            
                            <button type="submit" class="btn btn-success" style="width: 100%">Save Profile</button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- TAB: MY TASKS -->
            <div id="tab-tasks" class="tab-content">
                <div class="glass-card">
                    <h3><i class="fas fa-tasks"></i> My To-Do List</h3>
                    <c:if test="${empty tasks}">
                        <div style="text-align: center; padding: 3rem; opacity: 0.6;">
                            <i class="fas fa-clipboard-check" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                            <p>No pending tasks. Great job!</p>
                        </div>
                    </c:if>
                    <c:forEach items="${tasks}" var="task">
                        <div class="task-item">
                            <span>${task.description}</span>
                            <form action="${pageContext.request.contextPath}/employee/mark-task-done/${task.id}" method="post" style="margin: 0;">
                                <button type="submit" class="btn btn-primary" style="padding: 0.3rem 0.6rem;"><i class="fas fa-check"></i></button>
                            </form>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <!-- TAB: LEAVES -->
            <div id="tab-leaves" class="tab-content">
                <div class="grid-2">
                    <div class="glass-card">
                        <h3><i class="fas fa-umbrella-beach"></i> Apply for Leave</h3>
                        <div style="display:flex; justify-content:space-between; margin-bottom: 1rem; opacity: 0.8;">
                            <span>Casual Balance: <b>${employee.leaveBalanceCasual}</b></span>
                            <span>Sick Balance: <b>${employee.leaveBalanceSick}</b></span>
                        </div>
                        <form action="${pageContext.request.contextPath}/employee/submit-leave" method="post">
                            <input type="date" name="startDate" required title="Start Date">
                            <input type="date" name="endDate" required title="End Date">
                            <textarea name="reason" placeholder="Reason for leave" required rows="3"></textarea>
                            <button type="submit" class="btn btn-accent" style="width: 100%">Submit Request</button>
                        </form>
                    </div>
                    
                    <div class="glass-card" style="max-height: 400px; overflow-y: auto;">
                        <h3 style="margin-top: 0;">Recent Applications</h3>
                        <table>
                            <thead><tr><th>Dates</th><th>Reason</th><th>Status</th></tr></thead>
                            <tbody>
                                <c:forEach items="${myLeaves}" var="leave">
                                    <tr>
                                        <td>${leave.startDate} to ${leave.endDate}</td>
                                        <td>${leave.reason}</td>
                                        <td><span class="badge ${leave.status}">${leave.status}</span></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- TAB: HELPDESK -->
            <div id="tab-helpdesk" class="tab-content">
                <div class="glass-card">
                    <h3><i class="fas fa-headset"></i> IT Helpdesk</h3>
                    <form action="${pageContext.request.contextPath}/employee/raise-ticket" method="post" style="display: flex; gap: 1rem; align-items: flex-start;">
                        <textarea name="issue" placeholder="Describe your IT issue... (e.g. Printer not working, Software access needed)" required rows="2" style="margin-bottom: 0;"></textarea>
                        <button type="submit" class="btn btn-danger" style="white-space: nowrap; padding: 1.1rem 2rem;">Raise Ticket <i class="fas fa-paper-plane"></i></button>
                    </form>
                    
                    <table style="margin-top: 2rem;">
                        <thead><tr><th>Ticket Issue</th><th>Date Raised</th><th>Status</th></tr></thead>
                        <tbody>
                            <c:forEach items="${myTickets}" var="ticket">
                                <tr>
                                    <td>${ticket.issue}</td>
                                    <td>${ticket.createdAt}</td>
                                    <td><span class="badge ${ticket.status}">${ticket.status}</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
    
    <script>
        // Tab Switching Logic
        function switchTab(tabId, element) {
            const tabs = document.querySelectorAll('.tab-content');
            tabs.forEach(t => t.classList.remove('active'));
            
            document.getElementById('tab-' + tabId).classList.add('active');
            
            const links = document.querySelectorAll('.nav-link');
            links.forEach(l => l.classList.remove('active'));
            element.classList.add('active');
            
            document.getElementById('pageTitle').innerText = element.innerText;
        }

        function toggleEditProfile() {
            const viewSection = document.getElementById('profile-view-section');
            const editSection = document.getElementById('profile-edit-section');
            if (viewSection.style.display === 'none') {
                viewSection.style.display = 'block';
                editSection.style.display = 'none';
            } else {
                viewSection.style.display = 'none';
                editSection.style.display = 'block';
            }
        }

        // Clock
        function updateClock() {
            document.getElementById('clock').innerText = new Date().toLocaleTimeString();
        }
        setInterval(updateClock, 1000);
        updateClock();

        // Theme Toggle
        function toggleTheme() {
            const body = document.body;
            body.classList.toggle('dark-mode');
            const isDark = body.classList.contains('dark-mode');
            localStorage.setItem('aegisTheme', isDark ? 'dark' : 'light');
            document.getElementById('themeBtn').innerHTML = isDark ? '<i class="fas fa-sun"></i>' : '<i class="fas fa-moon"></i>';
        }

        const savedTheme = localStorage.getItem('aegisTheme');
        if (savedTheme === 'dark' || (!savedTheme && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
            document.body.classList.add('dark-mode');
            document.getElementById('themeBtn').innerHTML = '<i class="fas fa-sun"></i>';
        }

        // Geolocation Punching
        function submitPunch(action) {
            if ("geolocation" in navigator) {
                navigator.geolocation.getCurrentPosition(
                    function(position) {
                        document.getElementById('punchAction').value = action;
                        document.getElementById('punchLat').value = position.coords.latitude;
                        document.getElementById('punchLng').value = position.coords.longitude;
                        document.getElementById('punchForm').submit();
                    },
                    function(error) {
                        alert("Error getting location: " + error.message + ". Please enable location services to punch in.");
                    },
                    { enableHighAccuracy: true }
                );
            } else {
                alert("Geolocation is not supported by your browser.");
            }
        }
    </script>
</body>
</html>
