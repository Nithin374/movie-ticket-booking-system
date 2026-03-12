<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cinema.dao.MovieDAO" %>
<%@ page import="com.cinema.model.Movie" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String userCity = (String) session.getAttribute("userCity");
    if (userCity == null || userCity.trim().isEmpty()) {
        response.sendRedirect("city-selection.jsp");
        return;
    }
    
    String movieTitle = request.getParameter("movieTitle");
    if (movieTitle == null || movieTitle.trim().isEmpty()) {
        response.sendRedirect("home.jsp");
        return;
    }
    
    MovieDAO movieDAO = new MovieDAO();
    List<Movie> theaterMovies = movieDAO.getMoviesByTitleAndCity(movieTitle, userCity);
    
    if (theaterMovies.isEmpty()) {
        response.sendRedirect("home.jsp");
        return;
    }
    
    Movie firstMovie = theaterMovies.get(0);
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Theater - <%= firstMovie.getTitle() %></title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .theater-selection-container {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        
        .theater-box {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        
        .theater-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .movie-info-banner {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
        }
        
        .movie-info-banner h2 {
            margin: 0 0 10px 0;
            font-size: 28px;
        }
        
        .movie-info-banner p {
            margin: 5px 0;
            opacity: 0.9;
        }
        
        .theater-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .theater-card {
            background: #f8f9fa;
            border: 3px solid transparent;
            border-radius: 15px;
            padding: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .theater-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
            border-color: #667eea;
        }
        
        .theater-card.selected {
            border-color: #667eea;
            background: #e8eaf6;
        }
        
        .theater-name {
            font-size: 22px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }
        
        .theater-address {
            color: #666;
            font-size: 16px;
            margin-bottom: 15px;
        }
        
        .theater-price {
            font-size: 20px;
            color: #667eea;
            font-weight: bold;
        }
        
        .btn-continue {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-continue:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }
        
        .btn-continue:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
        
        .btn-back {
            display: inline-block;
            margin-bottom: 20px;
            padding: 10px 20px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        
        .btn-back:hover {
            background: #5a6268;
        }
    </style>
</head>
<body>
    <div class="theater-selection-container">
        <div class="theater-box">
            <a href="home.jsp" class="btn-back">← Back to Movies</a>
            
            <div class="movie-info-banner">
                <h2>🎬 <%= firstMovie.getTitle() %></h2>
                <p><strong>Genre:</strong> <%= firstMovie.getGenre() %> | <strong>Duration:</strong> <%= firstMovie.getDuration() %></p>
                <p><strong>Location:</strong> <%= userCity %></p>
            </div>
            
            <h3 style="text-align: center; margin-bottom: 20px; color: #333;">
                Select Your Theater
            </h3>
            
            <form id="theaterForm" action="booking-details.jsp" method="get">
                <input type="hidden" id="selectedMovieId" name="movieId" required>
                <input type="hidden" name="movieTitle" value="<%= movieTitle %>">
                
                <div class="theater-grid">
                    <% for (Movie movie : theaterMovies) { %>
                    <div class="theater-card" onclick="selectTheater('<%= movie.getId().toString() %>', '<%= movie.getTheaterName() %>')">
                        <div class="theater-name">🎭 <%= movie.getTheaterName() %></div>
                        <div class="theater-address">📍 <%= movie.getLocation() %></div>
                        <div class="theater-price">₹<%= String.format("%.0f", movie.getPrice()) %> per ticket</div>
                    </div>
                    <% } %>
                </div>
                
                <button type="submit" id="continueBtn" class="btn-continue" disabled>
                    Continue to Book Tickets
                </button>
            </form>
        </div>
    </div>
    
    <script>
        let selectedMovieId = null;
        
        function selectTheater(movieId, theaterName) {
            // Remove selected class from all cards
            document.querySelectorAll('.theater-card').forEach(card => {
                card.classList.remove('selected');
            });
            
            // Add selected class to clicked card
            event.currentTarget.classList.add('selected');
            
            // Set the hidden input value
            selectedMovieId = movieId;
            document.getElementById('selectedMovieId').value = movieId;
            
            // Enable the continue button
            document.getElementById('continueBtn').disabled = false;
        }
    </script>
</body>
</html>
