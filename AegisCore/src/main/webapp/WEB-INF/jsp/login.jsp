<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>AegisCore - Login</title>
            <link
                href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Inter:wght@400;600&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
            <style>
                :root {
                    --bg-light: #f0f2f5;
                    --bg-dark: #0f172a;
                    --glass-bg-light: rgba(255, 255, 255, 0.1);
                    --glass-bg-dark: rgba(15, 23, 42, 0.6);
                    --text-light: #333;
                    --text-dark: #e2e8f0;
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
                    background: linear-gradient(135deg, #1e3a8a, #3b0764, #000000);
                    background-size: 400% 400%;
                    animation: gradientBG 15s ease infinite;
                    color: white;
                    transition: background 0.5s;
                }

                @keyframes gradientBG {
                    0% {
                        background-position: 0% 50%;
                    }

                    50% {
                        background-position: 100% 50%;
                    }

                    100% {
                        background-position: 0% 50%;
                    }
                }

                .glass-panel {
                    background: rgba(255, 255, 255, 0.05);
                    backdrop-filter: blur(20px);
                    -webkit-backdrop-filter: blur(20px);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 20px;
                    padding: 3rem;
                    width: 100%;
                    max-width: 400px;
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
                    margin-bottom: 1rem;
                    filter: drop-shadow(0 0 10px rgba(99, 102, 241, 0.5));
                }

                .logo-text {
                    font-family: 'Orbitron', sans-serif;
                    font-size: 2rem;
                    font-weight: 700;
                    letter-spacing: 2px;
                    margin: 0;
                }

                .input-group {
                    position: relative;
                    margin-bottom: 1.5rem;
                }

                .input-group i {
                    position: absolute;
                    left: 1rem;
                    top: 50%;
                    transform: translateY(-50%);
                    color: rgba(255, 255, 255, 0.5);
                }

                .form-control {
                    width: 100%;
                    padding: 1rem 1rem 1rem 3rem;
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 10px;
                    color: white;
                    font-size: 1rem;
                    outline: none;
                    transition: all 0.3s ease;
                    box-sizing: border-box;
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
                }

                .alert-error {
                    background: rgba(239, 68, 68, 0.2);
                    border: 1px solid rgba(239, 68, 68, 0.5);
                    color: #fca5a5;
                }

                .alert-success {
                    background: rgba(34, 197, 94, 0.2);
                    border: 1px solid rgba(34, 197, 94, 0.5);
                    color: #86efac;
                }

                #splash-screen {
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: linear-gradient(135deg, #1e3a8a, #3b0764, #000000);
                    background-size: 400% 400%;
                    animation: gradientBG 15s ease infinite;
                    display: flex;
                    justify-content: center;
                    align-items: center;
                    z-index: 9999;
                    transition: opacity 0.6s ease-out;
                }

                .splash-glass {
                    background: rgba(255, 255, 255, 0.05);
                    backdrop-filter: blur(20px);
                    -webkit-backdrop-filter: blur(20px);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 20px;
                    padding: 4rem 3rem;
                    text-align: center;
                    box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                }

                #splash-screen img {
                    max-width: 220px;
                    margin-bottom: 20px;
                    animation: pulse-splash 1.5s ease-in-out infinite alternate;
                }

                @keyframes pulse-splash {
                    0% {
                        transform: scale(0.95);
                        filter: drop-shadow(0 0 10px rgba(99, 102, 241, 0.5));
                    }

                    100% {
                        transform: scale(1.05);
                        filter: drop-shadow(0 0 30px rgba(236, 72, 153, 0.8));
                    }
                }

                .hidden-splash {
                    opacity: 0;
                    pointer-events: none;
                }
            </style>
        </head>

        <body>

            <!-- Splash Screen Overlay -->
            <div id="splash-screen">
                <div class="splash-glass">
                    <img src="${pageContext.request.contextPath}/images/logo1.png" alt="AegisCore System Logo">
                    <h1
                        style="color: white; font-family: 'Orbitron', sans-serif; letter-spacing: 3px; font-size: 2.5rem; margin:0;">
                        AegisCore</h1>
                    <p style="color: rgba(255,255,255,0.6); margin-top: 10px;">Initializing Enterprise Domain...</p>
                </div>
            </div>

            <div class="glass-panel">
                <div class="logo-container">
                    <img src="${pageContext.request.contextPath}/images/logo.png" alt="AegisCore Logo">
                    <h1 class="logo-text">AegisCore</h1>
                    <p style="color: rgba(255,255,255,0.6); font-size: 0.9rem; margin-top: 5px;">Enterprise Management
                        System</p>
                </div>

                <c:if test="${param.error != null}">
                    <div class="alert alert-error">
                        <i class="fas fa-exclamation-circle"></i> Invalid credentials or account pending Admin approval.
                    </div>
                </c:if>

                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success">
                        <i class="fas fa-check-circle"></i> ${successMessage}
                    </div>
                </c:if>

                <c:if test="${param.logout != null}">
                    <div class="alert alert-success">
                        <i class="fas fa-check-circle"></i> You have been successfully logged out.
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/perform-login" method="post">
                    <div class="input-group">
                        <i class="fas fa-user-tag"></i>
                        <select name="role" class="form-control" required title="Select Role">
                            <option value="" disabled selected>Select your role...</option>
                            <option value="ROLE_SUPERADMIN">Super Admin</option>
                            <option value="ROLE_ADMIN">Department Admin</option>
                            <option value="ROLE_EMPLOYEE">Employee</option>
                        </select>
                    </div>

                    <div class="input-group">
                        <i class="fas fa-envelope"></i>
                        <input type="email" name="email" class="form-control" placeholder="Email Address" required>
                    </div>

                    <div class="input-group">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="password" class="form-control" placeholder="Password" required>
                    </div>

                    <button type="submit" class="btn-submit">
                        Sign In <i class="fas fa-arrow-right" style="margin-left: 8px;"></i>
                    </button>
                </form>

                <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem;">
                    New Employee? <br>
                    <a href="${pageContext.request.contextPath}/register"
                        style="color: #818cf8; text-decoration: none; margin-top: 5px; display: inline-block;">
                        <i class="fas fa-user-plus"></i> Register Here
                    </a>
                </div>
            </div>

            <script>
                window.addEventListener('load', function () {
                    setTimeout(function () {
                        var splash = document.getElementById('splash-screen');
                        if (splash) {
                            splash.classList.add('hidden-splash');
                            setTimeout(() => splash.style.display = 'none', 600);
                        }
                    }, 1200);
                });
            </script>
        </body>

        </html>