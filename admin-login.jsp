<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Cinema Booking</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="login-container">
        <div class="login-box admin-login-box">
            <div class="login-header">
                <span class="logo-icon">🔒</span>
                <h1 class="admin-title">ADMIN</h1>
                <p class="subtitle">CONTROL PANEL ACCESS</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="admin-login" method="post" class="login-form">
                <div class="form-group">
                    <label for="username">Admin Username</label>
                    <input type="text" id="username" name="username" required 
                           placeholder="admin" class="form-input">
                </div>

                <div class="form-group">
                    <label for="password">Admin Password</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Enter admin password" class="form-input">
                </div>

                <button type="submit" class="btn-primary">Login to Dashboard</button>
            </form>

            <div class="login-footer">
                <a href="login.jsp" class="link-green">← Back to User Login</a>
            </div>
        </div>
    </div>
</body>
</html>
