<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cinema.dao.BookingDAO" %>
<%@ page import="com.cinema.dao.MovieDAO" %>
<%@ page import="com.cinema.model.Booking" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    if (session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
    
    BookingDAO bookingDAO = new BookingDAO();
    MovieDAO movieDAO = new MovieDAO();
    com.cinema.dao.UserDAO userDAO = new com.cinema.dao.UserDAO();
    
    long totalBookings = bookingDAO.getTotalBookings();
    double totalRevenue = bookingDAO.getTotalRevenue();
    long activeMovies = movieDAO.getMovieCount();
    long seatsBooked = bookingDAO.getTotalSeatsBooked();
    
    // Calculate additional stats
    double averageBookingValue = totalBookings > 0 ? totalRevenue / totalBookings : 0;
    double occupancyRate = seatsBooked > 0 ? (seatsBooked * 100.0 / (totalBookings * 70)) : 0;
    
    List<Booking> recentBookings = bookingDAO.getRecentBookings(10);
    SimpleDateFormat sdf = new SimpleDateFormat("MM/dd/yyyy");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="admin-dashboard">
        <header class="admin-header">
            <div class="admin-header-content">
                <div class="admin-logo">
                    <span class="logo-icon">🎯</span>
                    <h1>Admin Dashboard</h1>
                </div>
                <a href="logout" class="btn-logout">Logout</a>
            </div>
        </header>

        <main class="admin-main">
            <div class="stats-grid">
                <div class="stat-card stat-bookings">
                    <div class="stat-value"><%= totalBookings %></div>
                    <div class="stat-label">TOTAL BOOKINGS</div>
                </div>

                <div class="stat-card stat-revenue">
                    <div class="stat-value">₹<%= String.format("%.2f", totalRevenue) %></div>
                    <div class="stat-label">TOTAL REVENUE</div>
                </div>

                <div class="stat-card stat-movies">
                    <div class="stat-value"><%= activeMovies %></div>
                    <div class="stat-label">ACTIVE MOVIES</div>
                </div>

                <div class="stat-card stat-seats">
                    <div class="stat-value"><%= seatsBooked %></div>
                    <div class="stat-label">SEATS BOOKED</div>
                </div>

                <div class="stat-card stat-average">
                    <div class="stat-value">₹<%= String.format("%.0f", averageBookingValue) %></div>
                    <div class="stat-label">AVG BOOKING VALUE</div>
                </div>

                <div class="stat-card stat-occupancy">
                    <div class="stat-value"><%= String.format("%.1f", occupancyRate) %>%</div>
                    <div class="stat-label">OCCUPANCY RATE</div>
                </div>
            </div>

            <div class="admin-tabs">
                <button class="admin-tab active" onclick="showTab('bookings')">
                    📋 BOOKINGS
                </button>
                <button class="admin-tab" onclick="showTab('movies')">
                    🎬 MOVIES
                </button>
                <button class="admin-tab" onclick="showTab('analytics')">
                    📊 ANALYTICS
                </button>
                <button class="admin-tab" onclick="showTab('users')">
                    👥 USERS
                </button>
            </div>

            <div id="bookingsTab" class="tab-content active">
                <div class="bookings-section">
                    <h2 class="section-title">Recent Bookings</h2>
                    
                    <div class="bookings-table-container">
                        <table class="bookings-table">
                            <thead>
                                <tr>
                                    <th>BOOKING ID</th>
                                    <th>MOVIE</th>
                                    <th>CUSTOMER</th>
                                    <th>LOCATION</th>
                                    <th>DATE</th>
                                    <th>SEATS</th>
                                    <th>PRICE</th>
                                    <th>STATUS</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Booking booking : recentBookings) { %>
                                <tr>
                                    <td class="booking-id"><%= booking.getBookingId() %>...</td>
                                    <td><%= booking.getMovieTitle() %></td>
                                    <td><%= booking.getCustomerName() %></td>
                                    <td><%= booking.getLocation() != null ? booking.getLocation() : "N/A" %></td>
                                    <td><%= sdf.format(booking.getShowDate()) %></td>
                                    <td><%= booking.getNumberOfSeats() %></td>
                                    <td>₹<%= String.format("%.0f", booking.getTotalPrice()) %></td>
                                    <td><span class="status-badge status-<%= booking.getStatus().toLowerCase() %>"><%= booking.getStatus() %></span></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div id="moviesTab" class="tab-content" style="display: none;">
                <div class="movies-management">
                    <h2 class="section-title">Movie Management</h2>
                    <p class="info-text">Total Active Movies: <%= activeMovies %></p>
                    <p class="info-text">Use MongoDB Compass or add movies via the database to manage the movie collection.</p>
                </div>
            </div>

            <div id="analyticsTab" class="tab-content" style="display: none;">
                <div class="analytics-section">
                    <h2 class="section-title">📊 Business Analytics</h2>
                    
                    <div class="analytics-grid">
                        <div class="analytics-card">
                            <h3>💰 Revenue Insights</h3>
                            <div class="analytics-item">
                                <span>Total Revenue:</span>
                                <strong>₹<%= String.format("%.2f", totalRevenue) %></strong>
                            </div>
                            <div class="analytics-item">
                                <span>Average per Booking:</span>
                                <strong>₹<%= String.format("%.2f", averageBookingValue) %></strong>
                            </div>
                            <div class="analytics-item">
                                <span>Revenue per Seat:</span>
                                <strong>₹<%= String.format("%.2f", seatsBooked > 0 ? totalRevenue / seatsBooked : 0) %></strong>
                            </div>
                        </div>

                        <div class="analytics-card">
                            <h3>🎫 Booking Insights</h3>
                            <div class="analytics-item">
                                <span>Total Bookings:</span>
                                <strong><%= totalBookings %></strong>
                            </div>
                            <div class="analytics-item">
                                <span>Total Seats Booked:</span>
                                <strong><%= seatsBooked %></strong>
                            </div>
                            <div class="analytics-item">
                                <span>Avg Seats per Booking:</span>
                                <strong><%= String.format("%.1f", totalBookings > 0 ? (double)seatsBooked / totalBookings : 0) %></strong>
                            </div>
                        </div>

                        <div class="analytics-card">
                            <h3>🎬 Movie Performance</h3>
                            <div class="analytics-item">
                                <span>Active Movies:</span>
                                <strong><%= activeMovies %></strong>
                            </div>
                            <div class="analytics-item">
                                <span>Occupancy Rate:</span>
                                <strong><%= String.format("%.1f", occupancyRate) %>%</strong>
                            </div>
                            <div class="analytics-item">
                                <span>Avg Bookings per Movie:</span>
                                <strong><%= String.format("%.1f", activeMovies > 0 ? (double)totalBookings / activeMovies : 0) %></strong>
                            </div>
                        </div>

                        <div class="analytics-card">
                            <h3>📈 Performance Status</h3>
                            <div class="analytics-item">
                                <span>System Status:</span>
                                <strong class="status-active">🟢 Active</strong>
                            </div>
                            <div class="analytics-item">
                                <span>Database:</span>
                                <strong class="status-active">🟢 Connected</strong>
                            </div>
                            <div class="analytics-item">
                                <span>Location:</span>
                                <strong>Cinema Complex</strong>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div id="usersTab" class="tab-content" style="display: none;">
                <div class="users-section">
                    <h2 class="section-title">👥 User Management</h2>
                    <div class="user-info-grid">
                        <div class="user-info-card">
                            <div class="user-info-icon">👤</div>
                            <div class="user-info-content">
                                <h3>Total Users</h3>
                                <p class="user-info-value">All registered customers</p>
                                <p class="user-info-note">Users can login with any credentials (Open Access Mode)</p>
                            </div>
                        </div>
                        <div class="user-info-card">
                            <div class="user-info-icon">🎟️</div>
                            <div class="user-info-content">
                                <h3>Active Customers</h3>
                                <p class="user-info-value"><%= totalBookings %> bookings made</p>
                                <p class="user-info-note">Customers who have completed bookings</p>
                            </div>
                        </div>
                        <div class="user-info-card">
                            <div class="user-info-icon">🔐</div>
                            <div class="user-info-content">
                                <h3>Admin Access</h3>
                                <p class="user-info-value">Secure dashboard</p>
                                <p class="user-info-note">Full system access and analytics</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script>
        function showTab(tabName) {
            const tabs = document.querySelectorAll('.admin-tab');
            const contents = document.querySelectorAll('.tab-content');
            
            tabs.forEach(tab => tab.classList.remove('active'));
            contents.forEach(content => {
                content.style.display = 'none';
                content.classList.remove('active');
            });
            
            const tabMap = {
                'bookings': { element: 'bookingsTab', index: 0 },
                'movies': { element: 'moviesTab', index: 1 },
                'analytics': { element: 'analyticsTab', index: 2 },
                'users': { element: 'usersTab', index: 3 }
            };
            
            if (tabMap[tabName]) {
                document.getElementById(tabMap[tabName].element).style.display = 'block';
                document.getElementById(tabMap[tabName].element).classList.add('active');
                tabs[tabMap[tabName].index].classList.add('active');
            }
        }
    </script>
</body>
</html>
