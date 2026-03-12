<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cinema.dao.MovieDAO" %>
<%@ page import="com.cinema.model.Movie" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String movieId = request.getParameter("movieId");
    MovieDAO movieDAO = new MovieDAO();
    Movie movie = movieDAO.getMovieById(movieId);
    
    if (movie == null) {
        response.sendRedirect("home.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Details - <%= movie.getTitle() %></title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="booking-container">
        <header class="header">
            <div class="header-content">
                <div class="logo">
                    <span class="logo-icon">⚡</span>
                    <h1>CINEMATIC EXPERIENCE</h1>
                </div>
                <div class="user-info">
                    <a href="home.jsp" class="btn-back">← Back to Movies</a>
                </div>
            </div>
        </header>

        <main class="booking-main">
            <div class="booking-header">
                <span class="booking-icon">🎟️</span>
                <h2>Booking Details</h2>
            </div>

            <div class="booking-info-card">
                <h3 class="booking-label">Selected Movie: <%= movie.getTitle() %></h3>
                <p><strong>Genre:</strong> <%= movie.getGenre() %></p>
                <p><strong>Duration:</strong> <%= movie.getDuration() %></p>
                <% if (movie.getLocation() != null && !movie.getLocation().isEmpty()) { %>
                <p><strong>📍 Location:</strong> <%= movie.getLocation() %></p>
                <% } else { %>
                <p><strong>📍 Location:</strong> Cinema Complex</p>
                <% } %>
                <p><strong>Price:</strong> ₹<%= String.format("%.0f", movie.getPrice()) %> per ticket</p>
                <p><strong>Customer:</strong> <%= session.getAttribute("username") %> (<%= session.getAttribute("username") %>@gmail.com)</p>
            </div>

            <form id="bookingForm" action="seat-selection.jsp" method="get">
                <input type="hidden" name="movieId" value="<%= movieId %>">
                <input type="hidden" name="movieTitle" value="<%= movie.getTitle() %>">
                <input type="hidden" name="price" value="<%= movie.getPrice() %>">
                
                <div class="form-section">
                    <label for="showDate" class="form-label">Show Date:</label>
                    <input type="date" id="showDate" name="showDate" required 
                           class="form-input-date" min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                </div>

                <div class="form-section">
                    <label for="showTime" class="form-label">Show Time:</label>
                    <select id="showTime" name="showTime" required class="form-select">
                        <option value="">Select time</option>
                        <option value="10:00 AM">10:00 AM</option>
                        <option value="01:00 PM">01:00 PM</option>
                        <option value="04:00 PM">04:00 PM</option>
                        <option value="07:00 PM">07:00 PM</option>
                        <option value="10:00 PM">10:00 PM</option>
                    </select>
                </div>

                <div class="form-section">
                    <label for="numberOfSeats" class="form-label">Number of Seats:</label>
                    <input type="number" id="numberOfSeats" name="numberOfSeats" 
                           min="1" max="10" value="1" required class="form-input-number">
                </div>

                <button type="submit" class="btn-primary btn-large">Continue to Seat Selection</button>
            </form>
        </main>
    </div>
</body>
</html>
