<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AegisCore - Edit Employee</title>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root {
            --primary: #6366f1;
            --accent: #ec4899;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b0764);
            color: white;
            padding: 2rem;
            box-sizing: border-box;
        }

        .glass-panel {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 2.5rem;
            width: 100%;
            max-width: 800px;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
        }

        .logo-container {
            text-align: center;
            margin-bottom: 2rem;
        }

        .logo-container i {
            font-size: 2.5rem;
            color: var(--accent);
            margin-bottom: 0.5rem;
        }

        .logo-text {
            font-family: 'Orbitron', sans-serif;
            font-size: 1.8rem;
            font-weight: 700;
            letter-spacing: 2px;
            margin: 0;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
        }

        @media (max-width: 650px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
        }

        .input-group {
            position: relative;
        }

        .input-group.full-width {
            grid-column: 1 / -1;
        }

        .input-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.8);
        }

        .input-group i {
            position: absolute;
            left: 1rem;
            top: 2.6rem;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.5);
        }

        .form-control {
            width: 100%;
            padding: 0.9rem 1rem 0.9rem 2.8rem;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            color: white;
            font-size: 0.95rem;
            outline: none;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-control[readonly] {
            background: rgba(0, 0, 0, 0.2);
            color: rgba(255, 255, 255, 0.5);
            cursor: not-allowed;
            border: 1px dashed rgba(255, 255, 255, 0.1);
        }

        input[type="date"]::-webkit-calendar-picker-indicator {
            filter: invert(1);
            cursor: pointer;
        }

        .form-control:focus:not([readonly]) {
            background: rgba(255, 255, 255, 0.1);
            border-color: var(--primary);
            box-shadow: 0 0 15px rgba(99, 102, 241, 0.3);
        }

        .form-control option {
            background: #1e3a8a;
            color: white;
        }

        .btn-submit {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, var(--primary), var(--success, #10b981));
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            margin-top: 1rem;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(16, 185, 129, 0.4);
        }

        .btn-cancel {
            width: 100%;
            padding: 1rem;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            color: white;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 1rem;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            box-sizing: border-box;
        }

        .btn-cancel:hover {
            background: rgba(255, 255, 255, 0.2);
        }
    </style>
</head>
<body>

    <div class="glass-panel">
        <div class="logo-container">
            <i class="fas fa-user-edit"></i>
            <h1 class="logo-text">Update Profile</h1>
            <p style="color: rgba(255,255,255,0.6); font-size: 0.9rem; margin-top: 5px;">Adjust salary and details for ${employee.name}</p>
        </div>

        <form action="${pageContext.request.contextPath}/admin/edit-employee/${employee.id}" method="post">
            <div class="form-grid">
                
                <!-- READ ONLY FIELDS -->
                <div class="input-group">
                    <label>Employee ID <span style="color:var(--accent); font-size:0.75rem;">(LOCKED)</span></label>
                    <i class="fas fa-fingerprint"></i>
                    <input type="text" class="form-control" value="${employee.id}" readonly>
                </div>

                <div class="input-group">
                    <label>Email Address <span style="color:var(--accent); font-size:0.75rem;">(LOCKED)</span></label>
                    <i class="fas fa-envelope"></i>
                    <input type="email" class="form-control" value="${employee.email}" readonly>
                </div>

                <!-- EDITABLE FIELDS -->
                <div class="input-group">
                    <label>Full Name</label>
                    <i class="fas fa-user"></i>
                    <input type="text" name="name" class="form-control" value="${employee.name}" required>
                </div>

                <div class="input-group">
                    <label>Phone Number</label>
                    <i class="fas fa-phone"></i>
                    <input type="tel" name="phone" class="form-control" value="${employee.phone}" required>
                </div>

                <div class="input-group">
                    <label>Date of Birth</label>
                    <i class="fas fa-calendar"></i>
                    <input type="date" name="dob" class="form-control" value="${employee.dob}" required>
                </div>

                <div class="input-group">
                    <label>Gender</label>
                    <i class="fas fa-venus-mars"></i>
                    <select name="gender" class="form-control" required>
                        <option value="Male" <c:if test="${employee.gender eq 'Male'}">selected</c:if>>Male</option>
                        <option value="Female" <c:if test="${employee.gender eq 'Female'}">selected</c:if>>Female</option>
                        <option value="Other" <c:if test="${employee.gender eq 'Other'}">selected</c:if>>Other</option>
                    </select>
                </div>

                <div class="input-group">
                    <label>Employment Type</label>
                    <i class="fas fa-briefcase"></i>
                    <select name="employmentType" class="form-control" required>
                        <option value="Full-Time" <c:if test="${employee.employmentType eq 'Full-Time'}">selected</c:if>>Full-Time</option>
                        <option value="Part-Time" <c:if test="${employee.employmentType eq 'Part-Time'}">selected</c:if>>Part-Time</option>
                        <option value="Contract Employee" <c:if test="${employee.employmentType eq 'Contract Employee'}">selected</c:if>>Contract Employee</option>
                        <option value="Independent Contractor" <c:if test="${employee.employmentType eq 'Independent Contractor'}">selected</c:if>>Independent Contractor</option>
                        <option value="Temporary" <c:if test="${employee.employmentType eq 'Temporary'}">selected</c:if>>Temporary</option>
                        <option value="On Call" <c:if test="${employee.employmentType eq 'On Call'}">selected</c:if>>On Call</option>
                        <option value="Volunteer" <c:if test="${employee.employmentType eq 'Volunteer'}">selected</c:if>>Volunteer</option>
                        <option value="Work From Home" <c:if test="${employee.employmentType eq 'Work From Home'}">selected</c:if>>Work From Home</option>
                    </select>
                </div>

                <div class="input-group">
                    <label>Job Role</label>
                    <i class="fas fa-id-badge"></i>
                    <input type="text" name="jobRole" class="form-control" value="${employee.jobRole}" required>
                </div>

                <!-- Department Only editable by ALL admins, hidden or readonly for dept admins -->
                <c:choose>
                    <c:when test="${currentDept eq 'ALL'}">
                        <div class="input-group">
                            <label>Department</label>
                            <i class="fas fa-building"></i>
                            <select name="department" class="form-control" required>
                                <option value="IT" <c:if test="${employee.department eq 'IT'}">selected</c:if>>IT</option>
                                <option value="HR" <c:if test="${employee.department eq 'HR'}">selected</c:if>>HR</option>
                                <option value="Finance" <c:if test="${employee.department eq 'Finance'}">selected</c:if>>Finance</option>
                                <option value="Engineering" <c:if test="${employee.department eq 'Engineering'}">selected</c:if>>Engineering</option>
                                <option value="Operations" <c:if test="${employee.department eq 'Operations'}">selected</c:if>>Operations</option>
                                <option value="Sales" <c:if test="${employee.department eq 'Sales'}">selected</c:if>>Sales</option>
                            </select>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="input-group">
                            <label>Department <span style="color:var(--accent); font-size:0.75rem;">(LOCKED TO YOU)</span></label>
                            <i class="fas fa-building"></i>
                            <input type="text" class="form-control" value="${employee.department}" readonly>
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="input-group">
                    <label>Base Salary (₹)</label>
                    <i class="fas fa-rupee-sign"></i>
                    <input type="number" step="0.01" name="salary" class="form-control" value="${employee.salary}" required>
                </div>

                <div class="input-group">
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn-cancel">Cancel</a>
                </div>
                <div class="input-group">
                    <button type="submit" class="btn-submit">
                        <i class="fas fa-save" style="position:static; transform:none; color:white; margin-right: 5px;"></i> Save Changes
                    </button>
                </div>
            </div>
        </form>
    </div>

</body>
</html>
