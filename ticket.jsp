<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cinema.dao.BookingDAO" %>
<%@ page import="com.cinema.model.Booking" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String bookingId = request.getParameter("bookingId");
    BookingDAO bookingDAO = new BookingDAO();
    Booking booking = bookingDAO.getBookingById(bookingId);
    
    if (booking == null) {
        response.sendRedirect("home.jsp");
        return;
    }
    
    SimpleDateFormat sdf = new SimpleDateFormat("MM/dd/yyyy");
    String formattedDate = sdf.format(booking.getShowDate());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Ticket - Booking Confirmed</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="ticket-container">
        <div class="ticket-box">
            <div class="ticket-header">
                <div class="success-icon">✅</div>
                <h2 class="ticket-title">Booking Confirmed!</h2>
                <p class="ticket-subtitle">Your e-ticket has been generated</p>
            </div>

            <div class="ticket-content">
                <div class="ticket-section">
                    <h3 class="ticket-section-title">🎬 Movie Details</h3>
                    <div class="ticket-details">
                        <div class="detail-row">
                            <span class="detail-label">Movie:</span>
                            <span class="detail-value"><%= booking.getMovieTitle() %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Date:</span>
                            <span class="detail-value"><%= formattedDate %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Time:</span>
                            <span class="detail-value"><%= booking.getShowTime() %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Location:</span>
                            <span class="detail-value"><%= booking.getLocation() %></span>
                        </div>
                    </div>
                </div>

                <div class="ticket-section">
                    <h3 class="ticket-section-title">🎫 Booking Information</h3>
                    <div class="ticket-details">
                        <div class="detail-row">
                            <span class="detail-label">Booking ID:</span>
                            <span class="detail-value booking-id"><%= booking.getBookingId() %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Customer:</span>
                            <span class="detail-value"><%= booking.getCustomerName() %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Seats:</span>
                            <span class="detail-value seats"><%= String.join(", ", booking.getSeats()) %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Number of Seats:</span>
                            <span class="detail-value"><%= booking.getNumberOfSeats() %></span>
                        </div>
                    </div>
                </div>

                <div class="ticket-section">
                    <h3 class="ticket-section-title">💰 Payment Details</h3>
                    <div class="ticket-details">
                        <div class="detail-row">
                            <span class="detail-label">Payment Method:</span>
                            <span class="detail-value"><%= booking.getPaymentMethod() %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Total Amount:</span>
                            <span class="detail-value total-amount">₹<%= String.format("%.0f", booking.getTotalPrice()) %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Status:</span>
                            <span class="detail-value status-confirmed"><%= booking.getStatus() %></span>
                        </div>
                    </div>
                </div>
            </div>

            <div class="ticket-actions">
                <a href="home.jsp" class="btn-primary">🏠 Back to Home</a>
            </div>

            <div class="ticket-footer">
                <p>Thank you for booking with Cinematic Experience!</p>
                <p class="ticket-note">Please show this ticket at the cinema entrance</p>
            </div>
        </div>
    </div>
</body>
</html>
