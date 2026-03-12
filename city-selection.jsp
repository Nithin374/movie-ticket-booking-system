<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Your City</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .city-selection-container {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .city-box {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            max-width: 500px;
            width: 100%;
        }
        
        .city-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .city-icon {
            font-size: 60px;
            margin-bottom: 15px;
        }
        
        .city-title {
            font-size: 28px;
            color: #333;
            margin-bottom: 10px;
        }
        
        .city-subtitle {
            color: #666;
            font-size: 16px;
        }
        
        .city-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-bottom: 20px;
        }
        
        .city-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 3px solid transparent;
        }
        
        .city-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }
        
        .city-card.selected {
            border-color: #ffd700;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        .city-name {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .city-emoji {
            font-size: 30px;
            margin-bottom: 10px;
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
        
        .welcome-text {
            text-align: center;
            color: #666;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="city-selection-container">
        <div class="city-box">
            <div class="city-header">
                <div class="city-icon">📍</div>
                <h2 class="city-title">Select Your City</h2>
                <p class="city-subtitle">Choose your location to see theaters near you</p>
            </div>
            
            <p class="welcome-text">Welcome, <strong><%= username %></strong>!</p>
            
            <form id="cityForm" action="select-city" method="post">
                <input type="hidden" id="selectedCity" name="city" required>
                
                <div class="city-grid">
                    <div class="city-card" onclick="selectCity('Chennai')">
                        <div class="city-emoji">🏙️</div>
                        <div class="city-name">Chennai</div>
                    </div>
                    
                    <div class="city-card" onclick="selectCity('Bangalore')">
                        <div class="city-emoji">🌆</div>
                        <div class="city-name">Bangalore</div>
                    </div>
                    
                    <div class="city-card" onclick="selectCity('Mumbai')">
                        <div class="city-emoji">🏢</div>
                        <div class="city-name">Mumbai</div>
                    </div>
                    
                    <div class="city-card" onclick="selectCity('Delhi')">
                        <div class="city-emoji">🏛️</div>
                        <div class="city-name">Delhi</div>
                    </div>
                    
                    <div class="city-card" onclick="selectCity('Hyderabad')">
                        <div class="city-emoji">🌃</div>
                        <div class="city-name">Hyderabad</div>
                    </div>
                    
                    <div class="city-card" onclick="selectCity('Pune')">
                        <div class="city-emoji">🌇</div>
                        <div class="city-name">Pune</div>
                    </div>
                </div>
                
                <button type="submit" id="continueBtn" class="btn-continue" disabled>
                    Continue to Book Tickets
                </button>
            </form>
        </div>
    </div>
    
    <script>
        let selectedCityValue = null;
        
        function selectCity(city) {
            // Remove selected class from all cards
            document.querySelectorAll('.city-card').forEach(card => {
                card.classList.remove('selected');
            });
            
            // Add selected class to clicked card
            event.currentTarget.classList.add('selected');
            
            // Set the hidden input value
            selectedCityValue = city;
            document.getElementById('selectedCity').value = city;
            
            // Enable the continue button
            document.getElementById('continueBtn').disabled = false;
        }
    </script>
</body>
</html>
