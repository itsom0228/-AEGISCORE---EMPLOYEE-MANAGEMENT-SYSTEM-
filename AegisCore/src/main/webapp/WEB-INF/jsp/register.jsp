<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AegisCore - Registration</title>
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
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            color: white;
            padding: 2rem;
            box-sizing: border-box;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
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

        .logo-container img {
            width: 80px;
            height: auto;
            border-radius: 12px;
            margin-bottom: 0.5rem;
            filter: drop-shadow(0 0 10px rgba(99, 102, 241, 0.5));
        }

        .logo-text {
            font-family: 'Orbitron', sans-serif;
            font-size: 1.8rem;
            font-weight: 700;
            letter-spacing: 2px;
            margin: 0;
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
            top: 2.6rem; /* Adjust for label */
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
        
        /* Specific hack for date input icon positioning and color */
        input[type="date"]::-webkit-calendar-picker-indicator {
            filter: invert(1);
            cursor: pointer;
        }

        .form-control:focus {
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
            background: linear-gradient(135deg, var(--primary), var(--accent));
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
            box-shadow: 0 5px 15px rgba(236, 72, 153, 0.4);
        }

        .alert {
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            text-align: center;
            font-size: 0.9rem;
            grid-column: 1 / -1;
        }

        .alert-error {
            background: rgba(239, 68, 68, 0.2);
            border: 1px solid rgba(239, 68, 68, 0.5);
            color: #fca5a5;
        }

        .link-text {
            text-align: center;
            margin-top: 1.5rem;
            font-size: 0.9rem;
        }

        .link-text a {
            color: #818cf8;
            text-decoration: none;
            transition: color 0.3s;
        }
        .link-text a:hover {
            color: #c084fc;
        }
    </style>
</head>
<body>

    <div class="glass-panel">
        <div class="logo-container">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="AegisCore Registration Logo">
            <h1 class="logo-text">Employee Registration</h1>
            <p style="color: rgba(255,255,255,0.6); font-size: 0.9rem; margin-top: 5px;">Join the AegisCore Enterprise</p>
        </div>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post" id="regForm">
            <div class="form-grid">
                
                <div class="input-group">
                    <label>Full Name</label>
                    <i class="fas fa-user"></i>
                    <input type="text" name="name" class="form-control" placeholder="e.g. John Doe" required>
                </div>

                <div class="input-group">
                    <label>Email Address</label>
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" class="form-control" placeholder="e.g. john@example.com" required>
                </div>

                <div class="input-group">
                    <label>Phone Number</label>
                    <i class="fas fa-phone"></i>
                    <input type="tel" name="phone" class="form-control" placeholder="e.g. +91 9876543210" required>
                </div>

                <div class="input-group">
                    <label>Date of Birth</label>
                    <i class="fas fa-calendar"></i>
                    <input type="date" name="dob" class="form-control" required>
                </div>

                <div class="input-group">
                    <label>Gender</label>
                    <i class="fas fa-venus-mars"></i>
                    <select name="gender" class="form-control" required>
                        <option value="" disabled selected>Select Gender</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>

                <div class="input-group">
                    <label>Employment Type</label>
                    <i class="fas fa-briefcase"></i>
                    <select name="employmentType" class="form-control" required>
                        <option value="" disabled selected>Select Type</option>
                        <option value="Full-Time">Full-Time</option>
                        <option value="Part-Time">Part-Time</option>
                        <option value="Contract Employee">Contract Employee</option>
                        <option value="Independent Contractor">Independent Contractor</option>
                        <option value="Temporary">Temporary</option>
                        <option value="On Call">On Call</option>
                        <option value="Volunteer">Volunteer</option>
                        <option value="Work From Home">Work From Home</option>
                    </select>
                </div>

                <div class="input-group">
                    <label>Job Role</label>
                    <i class="fas fa-id-badge"></i>
                    <input type="text" name="jobRole" class="form-control" placeholder="e.g. Sr. Developer" required>
                </div>

                <div class="input-group">
                    <label>Department</label>
                    <i class="fas fa-building"></i>
                    <select name="department" class="form-control" required>
                        <option value="" disabled selected>Select Department</option>
                        <option value="IT">IT</option>
                        <option value="HR">HR</option>
                        <option value="Finance">Finance</option>
                        <option value="Engineering">Engineering</option>
                        <option value="Operations">Operations</option>
                        <option value="Sales">Sales</option>
                    </select>
                </div>

                <div class="input-group">
                    <label>Password</label>
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" id="password" class="form-control" placeholder="Strength: strong" required>
                </div>

                <div class="input-group">
                    <label>Confirm Password</label>
                    <i class="fas fa-lock"></i>
                    <input type="password" id="confirmPassword" class="form-control" placeholder="Repeat Password" required>
                    <small id="pwdMatchMsg" style="color:#fca5a5; display:none; position:absolute; bottom:-18px; left:5px;">Passwords do not match!</small>
                </div>

                <div class="input-group full-width">
                    <button type="submit" class="btn-submit">
                        Submit Registration <i class="fas fa-paper-plane" style="margin-left: 8px;"></i>
                    </button>
                </div>
            </div>
        </form>

        <div class="link-text">
            Already have an account or awaiting approval? <br>
            <a href="${pageContext.request.contextPath}/login"><i class="fas fa-sign-in-alt"></i> Back to Login</a>
        </div>
    </div>

    <script>
        document.getElementById('regForm').addEventListener('submit', function(e) {
            var pwd = document.getElementById('password').value;
            var confPwd = document.getElementById('confirmPassword').value;
            if(pwd !== confPwd) {
                e.preventDefault();
                document.getElementById('pwdMatchMsg').style.display = 'block';
            }
        });
        document.getElementById('confirmPassword').addEventListener('input', function() {
            document.getElementById('pwdMatchMsg').style.display = 'none';
        });
    </script>
</body>
</html>
