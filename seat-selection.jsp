<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String movieTitle = request.getParameter("movieTitle");
    String showDate = request.getParameter("showDate");
    String showTime = request.getParameter("showTime");
    String numberOfSeatsStr = request.getParameter("numberOfSeats");
    double price = Double.parseDouble(request.getParameter("price"));
    int numberOfSeats = Integer.parseInt(numberOfSeatsStr);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Your Seats</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        let selectedSeats = [];
        let maxSeats = <%= numberOfSeats %>;
        let pricePerSeat = <%= price %>;
        let bookedSeats = [];

        function markBookedSeats() {
            console.log('Marking booked seats:', bookedSeats);
            bookedSeats.forEach(seat => {
                console.log('Looking for seat:', seat);
                const seatElement = document.querySelector(`[data-seat="${seat}"]`);
                console.log('Found element:', seatElement);
                if (seatElement) {
                    seatElement.classList.add('occupied');
                    seatElement.onclick = null;
                    console.log('Marked seat as occupied:', seat);
                } else {
                    console.log('Could not find seat element for:', seat);
                }
            });
            console.log('Finished marking seats');
        }

        function toggleSeat(element, seatId) {
            if (element.classList.contains('occupied')) {
                return;
            }

            if (element.classList.contains('selected')) {
                element.classList.remove('selected');
                selectedSeats = selectedSeats.filter(s => s !== seatId);
            } else {
                if (selectedSeats.length < maxSeats) {
                    element.classList.add('selected');
                    selectedSeats.push(seatId);
                } else {
                    alert('You can only select ' + maxSeats + ' seat(s)');
                    return;
                }
            }

            updateTotal();
        }

        function updateTotal() {
            const total = selectedSeats.length * pricePerSeat;
            document.getElementById('totalPrice').textContent = '₹' + total;
            document.getElementById('totalPriceInput').value = total;
            document.getElementById('seatsInput').value = selectedSeats.join(',');
        }

        function confirmBooking() {
            if (selectedSeats.length !== maxSeats) {
                alert('Please select exactly ' + maxSeats + ' seat(s)');
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <div class="seat-selection-container">
        <header class="header">
            <div class="header-content">
                <div class="logo">
                    <span class="logo-icon">⚡</span>
                    <h1>CINEMATIC EXPERIENCE</h1>
                </div>
            </div>
        </header>

        <main class="seat-main">
            <h2 class="section-title">Select Your Seats</h2>
            
            <div class="screen-container">
                <div class="screen">SCREEN</div>
            </div>

            <div class="seats-grid">
                <% 
                String[] rows = {"A", "B", "C", "D", "E", "F", "G"};
                int seatsPerRow = 10;
                for (String row : rows) {
                    out.println("<div class='seat-row'>");
                    for (int i = 1; i <= seatsPerRow; i++) {
                        String seatId = row + i;
                        out.println("<div class='seat' data-seat='" + seatId + "' onclick='toggleSeat(this, \"" + seatId + "\")'></div>");
                    }
                    out.println("</div>");
                }
                %>
            </div>

            <div class="seat-legend">
                <div class="legend-item">
                    <div class="seat available"></div>
                    <span>Available</span>
                </div>
                <div class="legend-item">
                    <div class="seat selected"></div>
                    <span>Selected</span>
                </div>
                <div class="legend-item">
                    <div class="seat occupied"></div>
                    <span>Occupied</span>
                </div>
            </div>

            <div class="total-price-container">
                <h3>Total Price: <span id="totalPrice">₹0</span></h3>
            </div>

            <form action="payment.jsp" method="post" onsubmit="return confirmBooking()">
                <input type="hidden" name="movieId" value="<%= request.getParameter("movieId") %>">
                <input type="hidden" name="movieTitle" value="<%= movieTitle %>">
                <input type="hidden" name="showDate" value="<%= showDate %>">
                <input type="hidden" name="showTime" value="<%= showTime %>">
                <input type="hidden" name="numberOfSeats" value="<%= numberOfSeats %>">
                <input type="hidden" name="price" value="<%= price %>">
                <input type="hidden" id="seatsInput" name="seats" value="">
                <input type="hidden" id="totalPriceInput" name="totalPrice" value="0">
                
                <button type="submit" class="btn-primary btn-large">Confirm Booking</button>
                <a href="booking-details.jsp?movieId=<%= request.getParameter("movieId") %>" class="btn-cancel">Cancel</a>
            </form>
        </main>
    </div>
    
    <script>
        // Fetch booked seats after DOM is fully rendered
        console.log('DOM fully loaded, fetching booked seats...');
        const allSeats = document.querySelectorAll('.seat');
        console.log('Total seat elements found:', allSeats.length);
        
        // Log first 5 seats to see their data-seat attributes
        for (let i = 0; i < Math.min(5, allSeats.length); i++) {
            console.log('Seat ' + i + ' data-seat:', allSeats[i].getAttribute('data-seat'));
        }
        
        fetch('booking?action=getBookedSeats&movieId=<%= request.getParameter("movieId") %>&movieTitle=<%= movieTitle %>&showDate=<%= showDate %>&showTime=<%= showTime %>')
            .then(response => {
                console.log('Response status:', response.status);
                return response.json();
            })
            .then(data => {
                console.log('Booked seats received:', data);
                bookedSeats = data;
                
                // Try to find and mark each booked seat
                data.forEach(seat => {
                    console.log('Searching for seat:', seat);
                    const selector = '[data-seat="' + seat + '"]';
                    console.log('Using selector:', selector);
                    const seatElement = document.querySelector(selector);
                    console.log('Found element:', seatElement);
                    
                    if (seatElement) {
                        seatElement.classList.add('occupied');
                        seatElement.onclick = null;
                        seatElement.style.cursor = 'not-allowed';
                        console.log('Successfully marked seat as occupied:', seat);
                    } else {
                        console.error('Could not find seat element for:', seat);
                    }
                });
            })
            .catch(error => {
                console.error('Error fetching booked seats:', error);
            });
    </script>
</body>
</html>
