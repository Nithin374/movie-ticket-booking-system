# 🔐 Test Credentials & Sample Data

## Login Credentials

### Admin Account
```
URL: http://localhost:8082/cinema-booking/admin-login.jsp

Username: admin
Password: admin123
Role: admin
```

**Features:**
- View dashboard with statistics
- Monitor all bookings
- Track total revenue
- See active movies count
- View seats booked
- Access recent bookings table

---

### Sample User Account
```
URL: http://localhost:8082/cinema-booking/

Username: nithin
Password: nithin123
Role: user
```

**Features:**
- Browse movies
- Book tickets
- Select seats
- Make payments
- Get e-tickets

---

### Create New Account
```
URL: http://localhost:8082/cinema-booking/register.jsp

Example:
Username: testuser
Email: test@example.com
Password: test123
Role: user (automatic)
```

---

## Pre-loaded Movies (8 Total)

### 1. Avatar: The Way of Water
- **Genre:** Sci-Fi/Adventure
- **Duration:** 3h 12min
- **Rating:** PG-13
- **Price:** ₹350 per ticket
- **Trailer:** https://www.youtube.com/watch?v=d9MyW72ELq0
- **Description:** Jake Sully and Ney'tiri have formed a family and are doing everything to stay together.

### 2. Spider-Man: Across the Spider-Verse
- **Genre:** Animation/Action
- **Duration:** 2h 20min
- **Rating:** PG
- **Price:** ₹300 per ticket
- **Trailer:** https://www.youtube.com/watch?v=cqGjhVJWtEg
- **Description:** Miles Morales catapults across the Multiverse, where he encounters a team of Spider-People.

### 3. The Super Mario Bros. Movie
- **Genre:** Animation/Comedy
- **Duration:** 1h 32min
- **Rating:** PG
- **Price:** ₹250 per ticket
- **Trailer:** https://www.youtube.com/watch?v=TnGl01FkMMo
- **Description:** A plumber named Mario travels through an underground labyrinth with his brother, Luigi.

### 4. Oppenheimer
- **Genre:** Biography/Drama
- **Duration:** 3h 0min
- **Rating:** R
- **Price:** ₹400 per ticket
- **Trailer:** https://www.youtube.com/watch?v=uYPbbksJxIg
- **Description:** The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb.

### 5. The Little Mermaid
- **Genre:** Fantasy/Musical
- **Duration:** 2h 15min
- **Rating:** PG
- **Price:** ₹280 per ticket
- **Trailer:** https://www.youtube.com/watch?v=kpGo2_d3oYE
- **Description:** A young mermaid makes a deal with a sea witch to trade her beautiful voice for human legs.

### 6. John Wick: Chapter 4
- **Genre:** Action/Thriller
- **Duration:** 2h 49min
- **Rating:** R
- **Price:** ₹380 per ticket
- **Trailer:** https://www.youtube.com/watch?v=qEVUtrk8_B4
- **Description:** John Wick uncovers a path to defeating The High Table.

### 7. Fast X
- **Genre:** Action/Crime
- **Duration:** 2h 21min
- **Rating:** PG-13
- **Price:** ₹350 per ticket
- **Trailer:** https://www.youtube.com/watch?v=32RAq6JzY-w
- **Description:** Dom Toretto and his family are targeted by the vengeful son of drug kingpin Hernan Reyes.

### 8. Guardians of the Galaxy Vol. 3
- **Genre:** Action/Adventure
- **Duration:** 2h 30min
- **Rating:** PG-13
- **Price:** ₹320 per ticket
- **Trailer:** https://www.youtube.com/watch?v=u3V5KDHRQvk
- **Description:** Still reeling from the loss of Gamora, Peter Quill rallies his team to defend the universe.

---

## Show Times Available

Select from 5 time slots:
- 10:00 AM
- 01:00 PM
- 04:00 PM
- 07:00 PM
- 10:00 PM

---

## Seat Map Layout

```
               SCREEN
    ━━━━━━━━━━━━━━━━━━━━━━━━━━

Row A:  A1  A2  A3  A4  A5  A6  A7  A8  A9  A10
Row B:  B1  B2  B3  B4  B5  B6  B7  B8  B9  B10
Row C:  C1  C2  C3  C4  C5  C6  C7  C8  C9  C10
Row D:  D1  D2  D3  D4  D5  D6  D7  D8  D9  D10
Row E:  E1  E2  E3  E4  E5  E6  E7  E8  E9  E10
Row F:  F1  F2  F3  F4  F5  F6  F7  F8  F9  F10
Row G:  G1  G2  G3  G4  G5  G6  G7  G8  G9  G10
```

**Total Seats:** 70 (7 rows × 10 columns)

**Seat Status Colors:**
- ⬜ White = Available
- 🟧 Orange = Selected
- ⬛ Gray = Occupied

---

## Payment Methods

Choose from 4 options:

1. **💳 Credit/Debit Card**
   - Visa, MasterCard, American Express
   - Secure payment processing

2. **📱 UPI**
   - Google Pay
   - PhonePe
   - Paytm
   - BHIM UPI

3. **🍎 Wallet**
   - Paytm Wallet
   - Amazon Pay
   - Freecharge
   - MobiKwik

4. **🏦 Net Banking**
   - All major banks supported
   - Secure bank gateway

---

## Sample Booking Flow

### Step 1: Login
```
URL: http://localhost:8082/cinema-booking/
Username: nithin
Password: nithin123
```

### Step 2: Select Movie
```
Click "Book Now" on any movie
Example: "The Super Mario Bros. Movie"
```

### Step 3: Booking Details
```
Show Date: 2025-12-15
Show Time: 07:00 PM
Number of Seats: 2
```

### Step 4: Select Seats
```
Click on available seats
Example: A1, A2
Total Price: ₹500 (2 × ₹250)
```

### Step 5: Payment
```
Select payment method: UPI
Click "Pay Now ₹500"
```

### Step 6: Get E-Ticket
```
Booking Confirmed!
Booking ID: abc12345
Movie: The Super Mario Bros. Movie
Date: 12/15/2025
Time: 07:00 PM
Seats: A1, A2
Amount: ₹500
```

---

## Admin Dashboard Data

### Statistics Display

**Total Bookings**
- Count of all bookings in database
- Updates in real-time

**Total Revenue**
- Sum of all booking prices
- Displayed in ₹ (Rupees)
- Format: ₹8310.00

**Active Movies**
- Count of movies in database
- Default: 8 movies

**Seats Booked**
- Total seats across all bookings
- Cumulative count

### Recent Bookings Table

Shows last 10 bookings with:
- Booking ID (truncated)
- Movie title
- Customer name
- Booking date
- Number of seats
- Total price
- Status badge (CONFIRMED/CANCELLED)

---

## Test Scenarios

### Scenario 1: New User Registration
1. Go to registration page
2. Enter: username=john, email=john@test.com, password=john123
3. Click "Create Account"
4. Redirected to login
5. Login with new credentials
6. Access home page

### Scenario 2: Book Multiple Seats
1. Login as nithin
2. Select "Avatar: The Way of Water"
3. Choose date and time
4. Select 4 seats (A1, A2, A3, A4)
5. Total: ₹1400 (4 × ₹350)
6. Pay with Credit Card
7. Receive e-ticket

### Scenario 3: Admin Monitoring
1. Login as admin
2. View dashboard
3. Check total bookings count
4. View revenue: ₹XXXX
5. See active movies: 8
6. Check seats booked: XX
7. Browse recent bookings table

### Scenario 4: Seat Availability Check
1. User A books seats A1, A2
2. User B tries to book same movie/time
3. Seats A1, A2 show as occupied (gray)
4. User B can only select available seats
5. Prevents double booking

---

## Database Sample Data

### Sample User Document
```json
{
  "_id": ObjectId("675fa1b2c3d4e5f6a7b8c9d0"),
  "username": "nithin",
  "email": "nithin@cinema.com",
  "password": "$2a$10$XYZ...",
  "role": "user"
}
```

### Sample Movie Document
```json
{
  "_id": ObjectId("675fa2c3d4e5f6a7b8c9d0e1"),
  "title": "The Super Mario Bros. Movie",
  "genre": "Animation/Comedy",
  "duration": "1h 32min",
  "rating": "PG",
  "price": 250.0,
  "posterUrl": "https://images.unsplash.com/...",
  "trailerUrl": "https://www.youtube.com/watch?v=TnGl01FkMMo",
  "description": "A plumber named Mario travels..."
}
```

### Sample Booking Document
```json
{
  "_id": ObjectId("675fa3d4e5f6a7b8c9d0e1f2"),
  "bookingId": "69292d70",
  "movieTitle": "The Super Mario Bros. Movie",
  "customerName": "nithin",
  "customerEmail": "nithin@cinema.com",
  "showDate": ISODate("2025-11-28T00:00:00.000Z"),
  "showTime": "10:00 AM",
  "seats": ["A9"],
  "numberOfSeats": 1,
  "totalPrice": 250.0,
  "status": "CONFIRMED",
  "paymentMethod": "UPI",
  "bookingDate": ISODate("2025-11-28T05:30:00.000Z"),
  "location": "PVR Cinemas, Forum Mall"
}
```

---

## MongoDB Queries (For Testing)

### View All Users
```javascript
use cinema_booking
db.users.find().pretty()
```

### View All Movies
```javascript
db.movies.find().pretty()
```

### View All Bookings
```javascript
db.bookings.find().pretty()
```

### Count Documents
```javascript
db.users.countDocuments()    // Should be 2 (admin + nithin)
db.movies.countDocuments()   // Should be 8
db.bookings.countDocuments() // Depends on test bookings
```

### Find Specific User
```javascript
db.users.findOne({username: "admin"})
db.users.findOne({username: "nithin"})
```

### Find Bookings by Customer
```javascript
db.bookings.find({customerName: "nithin"})
```

### Calculate Total Revenue
```javascript
db.bookings.aggregate([
  {$group: {_id: null, total: {$sum: "$totalPrice"}}}
])
```

### Get Booked Seats for Movie
```javascript
db.bookings.find({
  movieTitle: "The Super Mario Bros. Movie",
  showDate: ISODate("2025-11-28"),
  showTime: "10:00 AM",
  status: "CONFIRMED"
}, {seats: 1})
```

---

## Important Locations

### Application Root
```
http://localhost:8082/cinema-booking/
```

### All Pages
```
Login:          /login.jsp
Register:       /register.jsp
Home:           /home.jsp
Admin Login:    /admin-login.jsp
Admin Dash:     /admin-dashboard.jsp
Booking:        /booking-details.jsp?movieId=XXX
Seat Select:    /seat-selection.jsp
Payment:        /payment.jsp
Ticket:         /ticket.jsp?bookingId=XXX
```

---

## Default Settings

- **MongoDB Host:** localhost
- **MongoDB Port:** 27017
- **Database Name:** cinema_booking
- **Tomcat Port:** 8082
- **Context Path:** /cinema-booking
- **Cinema Location:** PVR Cinemas, Forum Mall

---

## Quick Test Checklist

- [ ] Can login as admin (admin/admin123)
- [ ] Can login as user (nithin/nithin123)
- [ ] Can register new user
- [ ] Can view 8 movies on home page
- [ ] Can click "Watch Trailer" (opens YouTube)
- [ ] Can select movie and go to booking
- [ ] Can choose date, time, and number of seats
- [ ] Can see seat map with 70 seats
- [ ] Can select multiple seats
- [ ] Previously booked seats show as occupied
- [ ] Total price updates correctly
- [ ] Can select payment method
- [ ] Can complete booking
- [ ] E-ticket displays correctly
- [ ] Can print ticket
- [ ] Admin dashboard shows statistics
- [ ] Admin can see recent bookings table
- [ ] Can logout successfully

---

**All test data is automatically created when you run DatabaseInitializer!**

Run this to populate database:
```powershell
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
```
