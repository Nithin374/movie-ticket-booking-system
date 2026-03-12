<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String movieTitle = request.getParameter("movieTitle");
    String movieId = request.getParameter("movieId");
    String showDate = request.getParameter("showDate");
    String showTime = request.getParameter("showTime");
    String seats = request.getParameter("seats");
    int numberOfSeats = Integer.parseInt(request.getParameter("numberOfSeats"));
    double totalPrice = Double.parseDouble(request.getParameter("totalPrice"));
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complete Payment</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="payment-container">
        <div class="payment-box">
            <div class="payment-header">
                <span class="payment-icon">💳</span>
                <h2>Complete Payment</h2>
            </div>

            <div class="booking-summary">
                <h3>📋 Booking Summary</h3>
                <p><strong>Movie:</strong> <%= movieTitle %></p>
                <p><strong>Date:</strong> <%= showDate %></p>
                <p><strong>Time:</strong> <%= showTime %></p>
                <p><strong>Seats:</strong> <%= seats %></p>
                <p><strong>Number of Seats:</strong> <%= numberOfSeats %></p>
            </div>

            <div class="total-amount">
                <h3>Total Amount: ₹<%= String.format("%.0f", totalPrice) %></h3>
            </div>

            <form action="booking" method="post" class="payment-form">
                <input type="hidden" name="movieId" value="<%= movieId %>">
                <input type="hidden" name="movieTitle" value="<%= movieTitle %>">
                <input type="hidden" name="showDate" value="<%= showDate %>">
                <input type="hidden" name="showTime" value="<%= showTime %>">
                <input type="hidden" name="seats" value="<%= seats %>">
                <input type="hidden" name="numberOfSeats" value="<%= numberOfSeats %>">
                <input type="hidden" name="totalPrice" value="<%= totalPrice %>">

                <div class="payment-methods-section">
                    <h3 class="payment-method-title">Select Payment Method</h3>
                    
                    <div class="payment-methods">
                        <label class="payment-method">
                            <input type="radio" name="paymentMethod" value="Credit/Debit Card" required onclick="showPaymentForm('card')">
                            <div class="payment-method-card">
                                <div class="payment-icon">💳</div>
                                <div class="payment-text">Credit/Debit Card</div>
                            </div>
                        </label>

                        <label class="payment-method">
                            <input type="radio" name="paymentMethod" value="UPI" onclick="showPaymentForm('upi')">
                            <div class="payment-method-card">
                                <div class="payment-icon">📱</div>
                                <div class="payment-text">UPI</div>
                            </div>
                        </label>

                        <label class="payment-method">
                            <input type="radio" name="paymentMethod" value="Wallet" onclick="showPaymentForm('wallet')">
                            <div class="payment-method-card">
                                <div class="payment-icon">🍎</div>
                                <div class="payment-text">Wallet</div>
                            </div>
                        </label>

                        <label class="payment-method">
                            <input type="radio" name="paymentMethod" value="Net Banking" onclick="showPaymentForm('netbanking')">
                            <div class="payment-method-card">
                                <div class="payment-icon">🏦</div>
                                <div class="payment-text">Net Banking</div>
                            </div>
                        </label>
                    </div>
                </div>

                <!-- Payment Details Forms -->
                <div id="card-form" class="payment-details-form" style="display:none;">
                    <h4>💳 Card Details</h4>
                    <div class="form-group">
                        <label for="cardNumber">Card Number</label>
                        <input type="text" id="cardNumber" name="cardNumber" placeholder="1234 5678 9012 3456" 
                               pattern="[0-9]{16}" maxlength="16" class="form-input">
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="expiryDate">Expiry Date</label>
                            <input type="text" id="expiryDate" name="expiryDate" placeholder="MM/YY" 
                                   pattern="[0-9]{2}/[0-9]{2}" maxlength="5" class="form-input">
                        </div>
                        <div class="form-group">
                            <label for="cvv">CVV</label>
                            <input type="text" id="cvv" name="cvv" placeholder="123" 
                                   pattern="[0-9]{3}" maxlength="3" class="form-input">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="cardName">Cardholder Name</label>
                        <input type="text" id="cardName" name="cardName" placeholder="Name on card" class="form-input">
                    </div>
                </div>

                <div id="upi-form" class="payment-details-form" style="display:none;">
                    <h4>📱 UPI Payment</h4>
                    <div class="form-group">
                        <label for="upiId">UPI ID</label>
                        <input type="text" id="upiId" name="upiId" placeholder="yourname@upi" 
                               pattern="[a-zA-Z0-9.\-_]{2,}@[a-zA-Z]{2,}" class="form-input">
                    </div>
                    <p class="payment-note">Enter your UPI ID (e.g., 9876543210@paytm, username@googlepay)</p>
                </div>

                <div id="wallet-form" class="payment-details-form" style="display:none;">
                    <h4>🍎 Wallet Payment</h4>
                    <div class="form-group">
                        <label for="walletType">Select Wallet</label>
                        <select id="walletType" name="walletType" class="form-input">
                            <option value="">Choose wallet</option>
                            <option value="Paytm">Paytm</option>
                            <option value="PhonePe">PhonePe</option>
                            <option value="GooglePay">Google Pay</option>
                            <option value="AmazonPay">Amazon Pay</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="walletNumber">Mobile Number</label>
                        <input type="text" id="walletNumber" name="walletNumber" placeholder="10-digit mobile number" 
                               pattern="[0-9]{10}" maxlength="10" class="form-input">
                    </div>
                </div>

                <div id="netbanking-form" class="payment-details-form" style="display:none;">
                    <h4>🏦 Net Banking</h4>
                    <div class="form-group">
                        <label for="bankName">Select Bank</label>
                        <select id="bankName" name="bankName" class="form-input">
                            <option value="">Choose your bank</option>
                            <option value="SBI">State Bank of India</option>
                            <option value="HDFC">HDFC Bank</option>
                            <option value="ICICI">ICICI Bank</option>
                            <option value="Axis">Axis Bank</option>
                            <option value="Kotak">Kotak Mahindra Bank</option>
                            <option value="PNB">Punjab National Bank</option>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn-pay" onclick="return validatePayment()">Pay Now ₹<%= String.format("%.0f", totalPrice) %></button>
                <a href="seat-selection.jsp?movieId=<%= request.getParameter("movieId") %>&movieTitle=<%= movieTitle %>&showDate=<%= showDate %>&showTime=<%= showTime %>&numberOfSeats=<%= numberOfSeats %>&price=<%= request.getParameter("price") %>" 
                   class="btn-cancel-payment">Cancel</a>
            </form>
        </div>
    </div>

    <script>
        function showPaymentForm(type) {
            // Hide all forms
            document.querySelectorAll('.payment-details-form').forEach(form => {
                form.style.display = 'none';
            });
            
            // Show selected form
            const formId = type + '-form';
            const form = document.getElementById(formId);
            if (form) {
                form.style.display = 'block';
            }
        }

        function validatePayment() {
            const selectedMethod = document.querySelector('input[name="paymentMethod"]:checked');
            
            if (!selectedMethod) {
                alert('Please select a payment method');
                return false;
            }

            const method = selectedMethod.value;

            // Validate based on payment method
            if (method === 'Credit/Debit Card') {
                const cardNumber = document.getElementById('cardNumber').value;
                const expiryDate = document.getElementById('expiryDate').value;
                const cvv = document.getElementById('cvv').value;
                const cardName = document.getElementById('cardName').value;

                if (!cardNumber || cardNumber.length !== 16) {
                    alert('Please enter a valid 16-digit card number');
                    return false;
                }
                if (!expiryDate || !expiryDate.match(/^\d{2}\/\d{2}$/)) {
                    alert('Please enter expiry date in MM/YY format');
                    return false;
                }
                if (!cvv || cvv.length !== 3) {
                    alert('Please enter a valid 3-digit CVV');
                    return false;
                }
                if (!cardName || cardName.trim() === '') {
                    alert('Please enter cardholder name');
                    return false;
                }
            } else if (method === 'UPI') {
                const upiId = document.getElementById('upiId').value;
                if (!upiId || !upiId.match(/^[a-zA-Z0-9.\-_]{2,}@[a-zA-Z]{2,}$/)) {
                    alert('Please enter a valid UPI ID (e.g., yourname@paytm)');
                    return false;
                }
            } else if (method === 'Wallet') {
                const walletType = document.getElementById('walletType').value;
                const walletNumber = document.getElementById('walletNumber').value;

                if (!walletType || walletType === '') {
                    alert('Please select a wallet');
                    return false;
                }
                if (!walletNumber || walletNumber.length !== 10) {
                    alert('Please enter a valid 10-digit mobile number');
                    return false;
                }
            } else if (method === 'Net Banking') {
                const bankName = document.getElementById('bankName').value;
                if (!bankName || bankName === '') {
                    alert('Please select your bank');
                    return false;
                }
            }

            return true;
        }
    </script>
</body>
</html>
