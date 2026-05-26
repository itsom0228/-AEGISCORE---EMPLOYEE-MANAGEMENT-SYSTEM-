<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AegisCore - Admin Command Center</title>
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
        .btn:hover { transform: translateY(-2px); box-shadow: 0 4px 12px rgba(0,0,0,0.15); }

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

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
        }
        .stat-box { text-align: center; padding: 2rem; }
        .stat-value {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        table { width: 100%; border-collapse: collapse; margin-top: 1rem; }
        th, td { padding: 1rem; text-align: left; border-bottom: 1px solid rgba(128, 128, 128, 0.2); }
        th { font-weight: 600; color: var(--primary); }

        .badge { padding: 0.3rem 0.8rem; border-radius: 20px; font-size: 0.8rem; font-weight: 600; }
        .badge.PENDING { background: rgba(245, 158, 11, 0.2); color: #d97706; }
        .badge.APPROVED { background: rgba(16, 185, 129, 0.2); color: #059669; }
        .badge.REJECTED { background: rgba(239, 68, 68, 0.2); color: #dc2626; }

        input, select, textarea {
            width: 100%; padding: 0.8rem; margin-bottom: 1rem;
            background: rgba(255, 255, 255, 0.1); border: 1px solid rgba(128, 128, 128, 0.3);
            border-radius: 8px; color: inherit; box-sizing: border-box;
        }
        body.dark-mode input, body.dark-mode select, body.dark-mode textarea { background: rgba(0, 0, 0, 0.2); }

        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; }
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
            <div style="font-size: 0.8rem; opacity: 0.7; margin-top:5px;">Admin Center</div>
        </div>
        <ul class="nav-links">
            <li><a class="nav-link active" onclick="switchTab('home', this)"><i class="fas fa-home"></i> Dashboard Home</a></li>
            <li><a class="nav-link" onclick="switchTab('approvals', this)">
                <i class="fas fa-user-clock"></i> Pending Approvals 
                <c:if test="${not empty pendingApprovals}"><span style="background:var(--accent); color:white; padding:2px 8px; border-radius:10px; font-size:0.75rem; margin-left:auto;">${pendingApprovals.size()}</span></c:if>
            </a></li>
            <li><a class="nav-link" onclick="switchTab('directory', this)"><i class="fas fa-users"></i> Employee Directory</a></li>
            <li><a class="nav-link" onclick="switchTab('leaves', this)"><i class="fas fa-calendar-times"></i> Leave Requests</a></li>
            <li><a class="nav-link" onclick="switchTab('helpdesk', this)"><i class="fas fa-headset"></i> IT Helpdesk</a></li>
            
            <li><a class="nav-link" onclick="switchTab('profile', this)"><i class="fas fa-user-circle"></i> My Profile</a></li>
        </ul>
        <div style="padding: 1.5rem;">
            <div style="font-size: 0.8rem; opacity: 0.7; text-align:center;">Logged in as: <br><b>${currentUser}</b> <br>Dept: ${currentDept}</div>
        </div>
    </div>

    <!-- Main Content Area -->
    <div class="main-wrapper">
        <div class="header">
            <h3><span id="pageTitle" style="opacity: 0.8; font-weight:400;">Dashboard Home</span></h3>
            <div class="controls">
                <a href="${pageContext.request.contextPath}/admin/export/employees" class="btn btn-success"><i class="fas fa-file-excel"></i> Export Excel</a>
                <button class="theme-toggle" onclick="toggleTheme()" id="themeBtn"><i class="fas fa-moon"></i></button>
                <form action="${pageContext.request.contextPath}/logout" method="post" style="margin:0;">
                    <button type="submit" class="btn btn-danger"><i class="fas fa-sign-out-alt"></i> Logout</button>
                </form>
            </div>
        </div>

        <div class="container">
            <c:if test="${not empty error}">
                <div class="glass-card" style="background: rgba(239, 68, 68, 0.2); border-color: #ef4444; color: #dc2626; padding: 1rem;">
                    <i class="fas fa-exclamation-triangle"></i> ${error}
                </div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="glass-card" style="background: rgba(16, 185, 129, 0.2); border-color: #10b981; color: #059669; padding: 1rem;">
                    <i class="fas fa-check-circle"></i> ${success}
                </div>
            </c:if>

            <!-- TAB: HOME -->
            <div id="tab-home" class="tab-content active">
                <div class="glass-card stats-grid">
                    <div class="stat-box">
                        <div class="stat-value">${totalEmployees}</div>
                        <div>Total Employees</div>
                    </div>
                    <div class="stat-box">
                        <div class="stat-value"><c:out value="${leaveRequests.size()}"/></div>
                        <div>Leave Requests</div>
                    </div>
                    <div class="stat-box">
                        <div class="stat-value"><c:out value="${tickets.size()}"/></div>
                        <div>IT Tickets</div>
                    </div>
                </div>
                
                <div class="grid-2">
                    <div class="glass-card" style="max-height: 400px; overflow-y:auto;">
                        <h3><i class="fas fa-bullhorn"></i> Company Notices</h3>
                        <c:if test="${empty notices}"><p style="opacity:0.6">No notices published yet.</p></c:if>
                        <c:forEach items="${notices}" var="notice">
                            <div style="background: rgba(0,0,0,0.05); padding: 1rem; border-radius: 8px; margin-bottom: 1rem;">
                                <small style="opacity:0.6">${notice.publishedDate}</small>
                                <p style="margin:0.5rem 0 0 0;">${notice.content}</p>
                            </div>
                        </c:forEach>
                    </div>
                    
                    <div class="glass-card">
                        <h3><i class="fas fa-tasks"></i> Assign Task</h3>
                        <form action="${pageContext.request.contextPath}/admin/assign-task" method="post">
                            <select name="employeeId" required>
                                <option value="" disabled selected>Select Employee</option>
                                <c:forEach items="${employees}" var="emp">
                                    <option value="${emp.id}">${emp.name} (${emp.department})</option>
                                </c:forEach>
                            </select>
                            <input type="text" name="description" placeholder="Task Description" required>
                            <button type="submit" class="btn btn-primary" style="width: 100%">Assign Task</button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- TAB: APPROVALS -->
            <div id="tab-approvals" class="tab-content">
                <div class="glass-card" style="border-color: var(--accent);">
                    <h3><i class="fas fa-user-clock" style="color: var(--accent)"></i> Pending Approvals</h3>
                    <c:choose>
                        <c:when test="${empty pendingApprovals}">
                            <div style="text-align: center; padding: 3rem; opacity: 0.6;">
                                <i class="fas fa-check-circle" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                                <p>No pending registrations in your department.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <table>
                                <thead>
                                    <tr><th>Name</th><th>Email</th><th>Job Role</th><th>Type</th><th>Dept</th><th>Action</th></tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${pendingApprovals}" var="emp">
                                        <tr>
                                            <td>${emp.name} <br><small style="opacity:0.7">Phone: ${emp.phone}</small></td>
                                            <td>${emp.email}</td>
                                            <td>${emp.jobRole}</td>
                                            <td>${emp.employmentType}</td>
                                            <td>${emp.department}</td>
                                            <td>
                                                <form action="${pageContext.request.contextPath}/admin/approve-employee/${emp.id}" method="post" style="margin:0;">
                                                    <button type="submit" class="btn btn-success"><i class="fas fa-user-check"></i> Approve</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- TAB: DIRECTORY -->
            <div id="tab-directory" class="tab-content">
                <div class="glass-card full-width">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                        <h3 style="margin: 0;"><i class="fas fa-users"></i> Employee Directory <c:if test="${currentDept ne 'ALL'}"><span style="font-size:0.9rem; opacity:0.7">(${currentDept} Only)</span></c:if></h3>
                        <div style="display: flex; gap: 1rem;">
                            <c:if test="${currentDept eq 'ALL'}">
                                <select id="deptFilter" onchange="filterEmployees()" style="padding: 0.5rem; margin-bottom: 0; min-width: 150px;">
                                    <option value="ALL">All Departments</option>
                                    <option value="IT">IT</option>
                                    <option value="HR">HR</option>
                                    <option value="Finance">Finance</option>
                                    <option value="Engineering">Engineering</option>
                                    <option value="Operations">Operations</option>
                                    <option value="Sales">Sales</option>
                                </select>
                            </c:if>
                            <input type="text" id="empSearch" onkeyup="filterEmployees()" placeholder="Search Name or Email..." style="padding: 0.5rem; margin-bottom: 0; min-width: 250px;">
                        </div>
                    </div>
                    <div style="overflow-x:auto;">
                        <table id="employeeTable">
                            <thead>
                                <tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Dept</th><th>Salary</th><th>Actions</th></tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${employees}" var="emp">
                                    <tr>
                                        <td>${emp.id}</td>
                                        <td>${emp.name} <br><small style="opacity:0.6">${emp.phone}</small></td>
                                        <td>${emp.email}</td>
                                        <td><span class="badge" style="background: rgba(99, 102, 241, 0.2); color:var(--primary)">${emp.jobRole}</span></td>
                                        <td class="emp-dept-cell">${emp.department}</td>
                                        <td>₹ ${emp.salary}</td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/edit-employee/${emp.id}" class="btn" style="background: rgba(59, 130, 246, 0.1); color: #3b82f6; padding: 0.3rem 0.6rem; font-size: 0.8rem;"><i class="fas fa-edit"></i> Edit</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- TAB: LEAVES -->
            <div id="tab-leaves" class="tab-content">
                <div class="glass-card">
                    <h3><i class="fas fa-calendar-times"></i> Leave Approvals</h3>
                    <table>
                        <thead>
                            <tr><th>Employee</th><th>Dates</th><th>Status</th><th>Action</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${leaveRequests}" var="leave">
                                <tr>
                                    <td>${leave.employee.name}</td>
                                    <td>${leave.startDate} to ${leave.endDate}</td>
                                    <td><span class="badge ${leave.status}">${leave.status}</span></td>
                                    <td>
                                        <c:if test="${leave.status == 'PENDING'}">
                                            <form action="${pageContext.request.contextPath}/admin/approve-leave/${leave.id}" method="post" style="display:inline;">
                                                <button type="submit" class="btn btn-success" style="padding: 0.3rem 0.6rem;"><i class="fas fa-check"></i></button>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/admin/reject-leave/${leave.id}" method="post" style="display:inline;">
                                                <button type="submit" class="btn btn-danger" style="padding: 0.3rem 0.6rem;"><i class="fas fa-times"></i></button>
                                            </form>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- TAB: HELPDESK -->
            <div id="tab-helpdesk" class="tab-content">
                <div class="glass-card">
                    <h3><i class="fas fa-headset"></i> IT Helpdesk</h3>
                    <table>
                        <thead>
                            <tr><th>Employee</th><th>Issue</th><th>Status</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${tickets}" var="ticket">
                                <tr>
                                    <td>${ticket.employee.name}</td>
                                    <td>${ticket.issue}</td>
                                    <td><span class="badge ${ticket.status}">${ticket.status}</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- TAB: PROFILE -->
            <div id="tab-profile" class="tab-content">
                <div class="glass-card" id="profile-view-section" style="max-width: 700px; margin: 0 auto;">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                        <h3 style="margin: 0;"><i class="fas fa-user"></i> Personal Details</h3>
                        <button class="btn btn-primary" onclick="toggleEditProfile()"><i class="fas fa-edit"></i> Edit</button>
                    </div>
                    <div style="background: rgba(255,255,255,0.05); padding: 1.5rem; border-radius: 12px;">
                        <p><strong>Name:</strong> ${admin.name}</p>
                        <p><strong>Email:</strong> ${admin.email}</p>
                        <p><strong>Department:</strong> ${admin.department}</p>
                        <p><strong>Phone:</strong> ${admin.phone != null ? admin.phone : 'Not set'}</p>
                        <p><strong>Date of Birth:</strong> ${admin.dob != null ? admin.dob : 'Not set'}</p>
                        <p><strong>Gender:</strong> ${admin.gender != null ? admin.gender : 'Not set'}</p>
                    </div>
                </div>

                <div class="glass-card" id="profile-edit-section" style="display: none; max-width: 700px; margin: 0 auto;">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                        <h3 style="margin: 0;"><i class="fas fa-edit"></i> Edit Profile</h3>
                        <button class="btn btn-danger" onclick="toggleEditProfile()"><i class="fas fa-times"></i> Cancel</button>
                    </div>
                    <form action="${pageContext.request.contextPath}/admin/edit-profile" method="post">
                        <label>Full Name</label>
                        <input type="text" name="name" value="${admin.name}" required>
                        
                        <label>Email (Uneditable)</label>
                        <input type="email" value="${admin.email}" disabled readonly style="opacity: 0.6; cursor: not-allowed;">
                        
                        <label>Department (Uneditable)</label>
                        <input type="text" value="${admin.department}" disabled readonly style="opacity: 0.6; cursor: not-allowed;">
                        
                        <label>Phone Number</label>
                        <input type="text" name="phone" value="${admin.phone}">
                        
                        <label>Date of Birth</label>
                        <input type="date" name="dob" value="${admin.dob}">
                        
                        <label>Gender</label>
                        <select name="gender">
                            <option value="" ${admin.gender == null ? 'selected' : ''}>Select Gender</option>
                            <option value="Male" ${admin.gender == 'Male' ? 'selected' : ''}>Male</option>
                            <option value="Female" ${admin.gender == 'Female' ? 'selected' : ''}>Female</option>
                            <option value="Other" ${admin.gender == 'Other' ? 'selected' : ''}>Other</option>
                        </select>
                        
                        <button type="submit" class="btn btn-success" style="width: 100%">Save Profile</button>
                    </form>
                </div>
            </div>

        </div>
    </div>
    
    <script>
        // Tab Switching Logic
        function switchTab(tabId, element) {
            // Hide all tabs
            const tabs = document.querySelectorAll('.tab-content');
            tabs.forEach(t => t.classList.remove('active'));
            
            // Show selected tab
            document.getElementById('tab-' + tabId).classList.add('active');
            
            // Update active link styling
            const links = document.querySelectorAll('.nav-link');
            links.forEach(l => l.classList.remove('active'));
            element.classList.add('active');
            
            // Update Page Title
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

        // Theme Logic
        function toggleTheme() {
            const body = document.body;
            body.classList.toggle('dark-mode');
            const isDark = body.classList.contains('dark-mode');
            localStorage.setItem('aegisTheme', isDark ? 'dark' : 'light');
            document.getElementById('themeBtn').innerHTML = isDark ? '<i class="fas fa-sun"></i>' : '<i class="fas fa-moon"></i>';
        }

        // Initialize Theme
        const savedTheme = localStorage.getItem('aegisTheme');
        if (savedTheme === 'dark' || (!savedTheme && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
            document.body.classList.add('dark-mode');
            document.getElementById('themeBtn').innerHTML = '<i class="fas fa-sun"></i>';
        }

        // Filter Logic
        function filterEmployees() {
            let searchInput = document.getElementById("empSearch");
            let deptSelect = document.getElementById("deptFilter");
            let filterText = searchInput ? searchInput.value.toLowerCase() : "";
            let filterDept = (deptSelect && deptSelect.value !== "ALL") ? deptSelect.value.toLowerCase() : "";
            let table = document.getElementById("employeeTable");
            let tr = table.getElementsByTagName("tr");
            
            for (let i = 1; i < tr.length; i++) {
                let tds = tr[i].getElementsByTagName("td");
                if (tds.length) {
                    let nameText = tds[1].textContent || tds[1].innerText;
                    let emailText = tds[2].textContent || tds[2].innerText;
                    let deptText = tds[4].textContent || tds[4].innerText;
                    
                    let textMatches = nameText.toLowerCase().includes(filterText) || emailText.toLowerCase().includes(filterText);
                    let deptMatches = filterDept === "" || deptText.toLowerCase() === filterDept;
                    
                    tr[i].style.display = (textMatches && deptMatches) ? "" : "none";
                }
            }
        }
    </script>
</body>
</html>
