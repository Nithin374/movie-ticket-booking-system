<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cinema.dao.MovieDAO" %>
<%@ page import="com.cinema.model.Movie" %>
<%@ page import="java.util.*" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Check if user has selected a city
    String userCity = (String) session.getAttribute("userCity");
    if (userCity == null || userCity.trim().isEmpty()) {
        response.sendRedirect("city-selection.jsp");
        return;
    }
    
    MovieDAO movieDAO = new MovieDAO();
    // Get all movies in user's city
    List<Movie> allMovies = movieDAO.getMoviesByCity(userCity);
    
    // Get unique movies (group by title, show only one card per movie)
    Map<String, Movie> uniqueMovies = new LinkedHashMap<String, Movie>();
    for (Movie movie : allMovies) {
        if (!uniqueMovies.containsKey(movie.getTitle())) {
            uniqueMovies.put(movie.getTitle(), movie);
        }
    }
    List<Movie> movies = new ArrayList<Movie>(uniqueMovies.values());
    
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cinematic Experience - Home</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="home-container">
        <header class="header">
            <div class="header-content">
                <div class="logo">
                    <span class="logo-icon">⚡</span>
                    <h1>CINEMATIC EXPERIENCE</h1>
                </div>
                <div class="user-info">
                    <span class="welcome-text">Welcome, <%= username %>!</span>
                    <span class="welcome-text" style="margin-left: 15px;">📍 <%= userCity %></span>
                    <a href="city-selection.jsp" class="btn-logout" style="margin-right: 10px;">Change City</a>
                    <a href="logout" class="btn-logout">Logout</a>
                </div>
            </div>
        </header>

        <main class="main-content">
            <div class="movies-section">
                <h2 class="section-title">
                    <span class="section-icon">🎬</span>
                    NOW SHOWING IN <%= userCity.toUpperCase() %>
                </h2>

                <% if (movies.isEmpty()) { %>
                <div style="text-align: center; padding: 50px; color: #666;">
                    <h3>No movies available in <%= userCity %> at the moment.</h3>
                    <p>Please check back later or <a href="city-selection.jsp">select a different city</a>.</p>
                </div>
                <% } else { %>
                <div class="movies-grid">
                    <% for (Movie movie : movies) { %>
                    <div class="movie-card">
                        <div class="movie-poster">
                            <img src="<%= movie.getPosterUrl() %>" alt="<%= movie.getTitle() %>">
                        </div>
                        <div class="movie-info">
                            <h3 class="movie-title"><%= movie.getTitle() %></h3>
                            <p class="movie-genre"><strong>Genre:</strong> <%= movie.getGenre() %></p>
                            <p class="movie-duration"><strong>Duration:</strong> <%= movie.getDuration() %></p>
                            <p class="movie-rating"><strong>Rating:</strong> <%= movie.getRating() %></p>
                            <p class="movie-price">₹<%= String.format("%.0f", movie.getPrice()) %> per ticket</p>
                            <div class="movie-actions">
                                <a href="theater-selection.jsp?movieTitle=<%= java.net.URLEncoder.encode(movie.getTitle(), "UTF-8") %>" 
                                   class="btn-book">Book Now</a>
                                <% if (movie.getTrailerUrl() != null && !movie.getTrailerUrl().isEmpty()) { %>
                                <a href="<%= movie.getTrailerUrl() %>" target="_blank" 
                                   class="btn-trailer">Watch Trailer</a>
                                <% } %>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
                <% } %>
            </div>
        </main>
    </div>
</body>
</html>
