# Cinema Booking System - Architecture Overview

## System Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────┐
│                         USER INTERFACE (JSP)                        │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐          │
│  │  Login   │  │ Register │  │   Home   │  │  Admin   │          │
│  │   Page   │  │   Page   │  │   Page   │  │  Login   │          │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘          │
│                                                                     │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐          │
│  │ Booking  │  │   Seat   │  │ Payment  │  │  Ticket  │          │
│  │ Details  │  │Selection │  │   Page   │  │   Page   │          │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘          │
│                                                                     │
│  ┌──────────────────────────────────────────────────┐             │
│  │           Admin Dashboard                        │             │
│  │  (Statistics, Bookings, Revenue, Movies)        │             │
│  └──────────────────────────────────────────────────┘             │
└─────────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│                     SERVLET LAYER (Controllers)                     │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐  ┌────────────┐  │
│  │   Login    │  │  Register  │  │   Logout   │  │   Movie    │  │
│  │  Servlet   │  │  Servlet   │  │  Servlet   │  │  Servlet   │  │
│  └────────────┘  └────────────┘  └────────────┘  └────────────┘  │
│                                                                     │
│  ┌────────────┐  ┌────────────┐                                   │
│  │  Booking   │  │AdminLogin  │                                   │
│  │  Servlet   │  │  Servlet   │                                   │
│  └────────────┘  └────────────┘                                   │
└─────────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│                      DAO LAYER (Data Access)                        │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐                   │
│  │  UserDAO   │  │ MovieDAO   │  │BookingDAO  │                   │
│  │            │  │            │  │            │                   │
│  │ •register  │  │ •getAll    │  │ •create    │                   │
│  │ •auth      │  │ •getById   │  │ •getAll    │                   │
│  │ •getUser   │  │ •getByTitle│  │ •getBooked │                   │
│  │            │  │ •count     │  │ •stats     │                   │
│  └────────────┘  └────────────┘  └────────────┘                   │
└─────────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│                      MODEL LAYER (Entities)                         │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐                   │
│  │    User    │  │   Movie    │  │  Booking   │                   │
│  │            │  │            │  │            │                   │
│  │ •username  │  │ •title     │  │ •bookingId │                   │
│  │ •email     │  │ •genre     │  │ •movie     │                   │
│  │ •password  │  │ •duration  │  │ •customer  │                   │
│  │ •role      │  │ •rating    │  │ •seats     │                   │
│  │            │  │ •price     │  │ •price     │                   │
│  │            │  │ •posterUrl │  │ •status    │                   │
│  └────────────┘  └────────────┘  └────────────┘                   │
└─────────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│                    UTILITY LAYER (Services)                         │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌──────────────────────┐  ┌──────────────────────┐               │
│  │ MongoDBConnection    │  │DatabaseInitializer   │               │
│  │                      │  │                      │               │
│  │ •getDatabase()       │  │ •initializeDB()      │               │
│  │ •close()             │  │ •createAdmin()       │               │
│  │                      │  │ •createMovies()      │               │
│  └──────────────────────┘  └──────────────────────┘               │
└─────────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│                    DATABASE LAYER (MongoDB)                         │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  Database: cinema_booking                                          │
│                                                                     │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐                   │
│  │   users    │  │   movies   │  │  bookings  │                   │
│  │ Collection │  │ Collection │  │ Collection │                   │
│  └────────────┘  └────────────┘  └────────────┘                   │
│                                                                     │
│  Connection: mongodb://localhost:27017                             │
└─────────────────────────────────────────────────────────────────────┘
```

## Data Flow Diagram

### User Booking Flow

```
┌────────────────────────────────────────────────────────────────────┐
│                                                                    │
│  1. User Login                                                     │
│     login.jsp → LoginServlet → UserDAO → MongoDB                  │
│     ↓ Session Created                                             │
│                                                                    │
│  2. Browse Movies                                                  │
│     home.jsp → MovieServlet → MovieDAO → MongoDB                  │
│     ↓ Display 8 Movies                                            │
│                                                                    │
│  3. Select Movie                                                   │
│     booking-details.jsp → User Input (Date, Time, Seats)          │
│     ↓                                                              │
│                                                                    │
│  4. Choose Seats                                                   │
│     seat-selection.jsp → BookingServlet (getBookedSeats)          │
│     ↓ Interactive Seat Map                                        │
│                                                                    │
│  5. Make Payment                                                   │
│     payment.jsp → User selects Payment Method                     │
│     ↓                                                              │
│                                                                    │
│  6. Confirm Booking                                                │
│     BookingServlet → BookingDAO → MongoDB (Save)                  │
│     ↓ Generate Booking ID                                         │
│                                                                    │
│  7. Get E-Ticket                                                   │
│     ticket.jsp → Display Ticket (Printable)                       │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
```

### Admin Flow

```
┌────────────────────────────────────────────────────────────────────┐
│                                                                    │
│  1. Admin Login                                                    │
│     admin-login.jsp → AdminLoginServlet → UserDAO                 │
│     ↓ Verify Role = "admin"                                       │
│                                                                    │
│  2. View Dashboard                                                 │
│     admin-dashboard.jsp                                            │
│     ↓                                                              │
│     ├─► BookingDAO.getTotalBookings()                             │
│     ├─► BookingDAO.getTotalRevenue()                              │
│     ├─► MovieDAO.getMovieCount()                                  │
│     ├─► BookingDAO.getTotalSeatsBooked()                          │
│     └─► BookingDAO.getRecentBookings(10)                          │
│     ↓                                                              │
│                                                                    │
│  3. Display Statistics                                             │
│     • Total Bookings: [Number]                                    │
│     • Total Revenue: ₹[Amount]                                    │
│     • Active Movies: [Number]                                     │
│     • Seats Booked: [Number]                                      │
│                                                                    │
│  4. Show Recent Bookings Table                                     │
│     [Booking ID | Movie | Customer | Date | Seats | Price]        │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
```

## Technology Stack

```
┌─────────────────────────────────────────────────────────────────┐
│                     FRONTEND                                    │
├─────────────────────────────────────────────────────────────────┤
│  • JSP (JavaServer Pages)                                       │
│  • HTML5                                                        │
│  • CSS3 (Custom styles)                                         │
│  • JavaScript (Seat selection, AJAX)                            │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│                     BACKEND                                     │
├─────────────────────────────────────────────────────────────────┤
│  • Java 11                                                      │
│  • Servlets (Request handling)                                 │
│  • JSTL (JSP Standard Tag Library)                             │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│                     DATABASE                                    │
├─────────────────────────────────────────────────────────────────┤
│  • MongoDB 5.0+                                                 │
│  • MongoDB Java Driver 4.11.1                                   │
│  • Collections: users, movies, bookings                         │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│                     BUILD & DEPLOY                              │
├─────────────────────────────────────────────────────────────────┤
│  • Maven 3.9+ (Build tool)                                      │
│  • Apache Tomcat 9.0+ (Server)                                  │
│  • WAR packaging                                                │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│                     SECURITY                                    │
├─────────────────────────────────────────────────────────────────┤
│  • BCrypt (Password hashing)                                    │
│  • Session management                                           │
│  • Role-based access control                                    │
└─────────────────────────────────────────────────────────────────┘
```

## Security Features

```
┌─────────────────────────────────────────────────────────────────┐
│                  AUTHENTICATION FLOW                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  User enters: username + password                               │
│         ↓                                                       │
│  Servlet receives plain password                                │
│         ↓                                                       │
│  UserDAO.authenticateUser()                                     │
│         ↓                                                       │
│  Retrieve user from MongoDB                                     │
│         ↓                                                       │
│  BCrypt.checkpw(plain, hashed)                                  │
│         ↓                                                       │
│  If match: Create session                                       │
│         ↓                                                       │
│  session.setAttribute("username", user.getUsername())           │
│  session.setAttribute("role", user.getRole())                   │
│         ↓                                                       │
│  Redirect based on role:                                        │
│    • admin → admin-dashboard.jsp                                │
│    • user  → home.jsp                                           │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                  AUTHORIZATION FLOW                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Every protected page checks:                                   │
│                                                                 │
│  HttpSession session = request.getSession(false);               │
│  if (session == null || session.getAttribute("username") == null) {│
│      response.sendRedirect("login.jsp");                        │
│      return;                                                    │
│  }                                                              │
│                                                                 │
│  Admin pages additionally check:                                │
│  String role = (String) session.getAttribute("role");           │
│  if (!"admin".equals(role)) {                                   │
│      response.sendRedirect("admin-login.jsp");                  │
│  }                                                              │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

## Database Schema

```
┌─────────────────────────────────────────────────────────────────┐
│  Collection: users                                              │
├─────────────────────────────────────────────────────────────────┤
│  {                                                              │
│    _id: ObjectId("..."),                                        │
│    username: "admin",                                           │
│    email: "admin@cinema.com",                                   │
│    password: "$2a$10$...",  // BCrypt hashed                    │
│    role: "admin"  // or "user"                                  │
│  }                                                              │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│  Collection: movies                                             │
├─────────────────────────────────────────────────────────────────┤
│  {                                                              │
│    _id: ObjectId("..."),                                        │
│    title: "Avatar: The Way of Water",                           │
│    genre: "Sci-Fi/Adventure",                                   │
│    duration: "3h 12min",                                        │
│    rating: "PG-13",                                             │
│    price: 350.0,                                                │
│    posterUrl: "https://...",                                    │
│    trailerUrl: "https://youtube.com/...",                       │
│    description: "..."                                           │
│  }                                                              │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│  Collection: bookings                                           │
├─────────────────────────────────────────────────────────────────┤
│  {                                                              │
│    _id: ObjectId("..."),                                        │
│    bookingId: "a1b2c3d4",                                       │
│    movieTitle: "Avatar: The Way of Water",                      │
│    customerName: "nithin",                                      │
│    customerEmail: "nithin@cinema.com",                          │
│    showDate: ISODate("2025-12-15T00:00:00Z"),                  │
│    showTime: "07:00 PM",                                        │
│    seats: ["A1", "A2"],                                         │
│    numberOfSeats: 2,                                            │
│    totalPrice: 700.0,                                           │
│    status: "CONFIRMED",                                         │
│    paymentMethod: "UPI",                                        │
│    bookingDate: ISODate("2025-12-08T10:30:00Z"),               │
│    location: "PVR Cinemas, Forum Mall"                          │
│  }                                                              │
└─────────────────────────────────────────────────────────────────┘
```

## File Structure Details

```
src/main/
├── java/com/cinema/
│   ├── dao/
│   │   ├── UserDAO.java          (User CRUD + Authentication)
│   │   ├── MovieDAO.java         (Movie CRUD + Queries)
│   │   └── BookingDAO.java       (Booking CRUD + Statistics)
│   │
│   ├── model/
│   │   ├── User.java             (User entity + toDocument/fromDocument)
│   │   ├── Movie.java            (Movie entity + conversions)
│   │   └── Booking.java          (Booking entity + conversions)
│   │
│   ├── servlet/
│   │   ├── LoginServlet.java     (POST: authenticate user)
│   │   ├── RegisterServlet.java  (POST: create new user)
│   │   ├── LogoutServlet.java    (GET: invalidate session)
│   │   ├── MovieServlet.java     (GET: list all movies)
│   │   ├── BookingServlet.java   (GET: booked seats, POST: create booking)
│   │   └── AdminLoginServlet.java (POST: authenticate admin)
│   │
│   └── util/
│       ├── MongoDBConnection.java    (Singleton connection manager)
│       └── DatabaseInitializer.java  (Populate initial data)
│
└── webapp/
    ├── css/
    │   └── style.css             (2000+ lines of styling)
    │
    ├── WEB-INF/
    │   └── web.xml               (Servlet mappings)
    │
    └── *.jsp                     (10 JSP pages)
```

---

**Architecture Type:** MVC (Model-View-Controller)  
**Design Pattern:** DAO (Data Access Object)  
**Status:** Production Ready ✅
