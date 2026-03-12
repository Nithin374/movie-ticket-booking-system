<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome Back - Cinema Booking</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="login-container">
        <div class="login-box">
            <div class="login-header">
                <span class="logo-icon">⚡</span>
                <h1>Welcome Back</h1>
                <p class="subtitle">Access your cinematic journey</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message"><%= request.getAttribute("error") %></div>
            <% } %>
            <% if (request.getAttribute("success") != null) { %>
                <div class="success-message"><%= request.getAttribute("success") %></div>
            <% } %>

            <form action="login" method="post" class="login-form">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required 
                           placeholder="Enter your username" class="form-input">
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Enter your password" class="form-input">
                </div>

                <button type="submit" class="btn-primary">ACCESS CINEMA</button>
            </form>
            
            <div class="register-section">
                <a href="register.jsp" class="btn-register">CREATE NEW ACCOUNT</a>
            </div>

            <div class="login-footer">
                <p>Don't have an account? <a href="register.jsp" class="link-orange">Join the Experience</a></p>
                <a href="admin-login.jsp" class="admin-link">
                    <span class="admin-icon">🔒</span> Admin Portal
                </a>
            </div>
        </div>
    </div>
</body>
</html>
