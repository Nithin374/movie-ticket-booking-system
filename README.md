# 🎬 Cinema Booking System

A complete Movie Ticket Booking System built with Java, JSP, Servlets, and MongoDB.

## ✨ Features

### 1. User Authentication Module
- User registration and login
- Admin authentication with separate login portal
- Password hashing with BCrypt
- Session management

### 2. Movie and Show Management
- Display 8+ movies with posters
- Movie details (genre, duration, rating, price)
- Watch trailer links for each movie
- Dynamic movie catalog

### 3. Seat Selection and Booking Module
- Interactive seat selection interface
- Real-time seat availability
- Visual seat map with screen display
- Multiple seat selection support
- Booked seats tracking

### 4. Payment and E-Ticket Generation
- Multiple payment methods:
  - Credit/Debit Card
  - UPI
  - Wallet
  - Net Banking
- Digital e-ticket generation
- Booking confirmation with unique booking ID
- Printable tickets

### 5. Admin Dashboard
- Total bookings statistics
- Total revenue tracking
- Active movies count
- Total seats booked
- Recent bookings table with details
- Movie management interface

### 6. MongoDB Connectivity
- Secure database connection
- Collections: users, movies, bookings
- Real-time data synchronization

## 🛠️ Technologies Used

- **Backend:** Java, JSP, Servlets
- **Database:** MongoDB
- **Build Tool:** Maven
- **Password Security:** BCrypt
- **JSON Processing:** Gson
- **Server:** Apache Tomcat

## 📋 Prerequisites

1. **Java JDK 11 or higher**
2. **Apache Maven**
3. **MongoDB** (running on localhost:27017)
4. **Apache Tomcat 9 or higher**

## 🚀 Installation & Setup

### Step 1: Install MongoDB
1. Download MongoDB from https://www.mongodb.com/try/download/community
2. Install and start MongoDB service
3. MongoDB should be running on `mongodb://localhost:27017`

### Step 2: Install Apache Tomcat
1. Download Apache Tomcat 9 from https://tomcat.apache.org/download-90.cgi
2. Extract to a directory (e.g., `C:\apache-tomcat-9.0.x`)

### Step 3: Build the Project
Open PowerShell in the project directory and run:

```powershell
mvn clean package
```

This will create a WAR file in the `target` directory.

### Step 4: Initialize Database
Run the database initializer to create sample movies and admin user:

```powershell
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
```

### Step 5: Deploy to Tomcat

**Option A: Manual Deployment**
1. Copy `target/cinema-booking.war` to Tomcat's `webapps` folder
2. Start Tomcat by running `bin/startup.bat` (Windows) or `bin/startup.sh` (Linux/Mac)

**Option B: Using Maven**
```powershell
# Configure Tomcat in pom.xml first, then:
mvn tomcat7:deploy
```

### Step 6: Access the Application
Open your browser and go to:
- **User Interface:** http://localhost:8082/cinema-booking/
- **Admin Panel:** http://localhost:8082/cinema-booking/admin-login.jsp

## 🔐 Default Credentials

### Admin Login
- **Username:** admin
- **Password:** admin123

### Sample User Login
- **Username:** nithin
- **Password:** nithin123

Or create a new account using the registration page.

## 📁 Project Structure

```
ooad eruthi/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── cinema/
│   │   │           ├── dao/          # Data Access Objects
│   │   │           │   ├── BookingDAO.java
│   │   │           │   ├── MovieDAO.java
│   │   │           │   └── UserDAO.java
│   │   │           ├── model/        # Data Models
│   │   │           │   ├── Booking.java
│   │   │           │   ├── Movie.java
│   │   │           │   └── User.java
│   │   │           ├── servlet/      # Servlets
│   │   │           │   ├── AdminLoginServlet.java
│   │   │           │   ├── BookingServlet.java
│   │   │           │   ├── LoginServlet.java
│   │   │           │   ├── LogoutServlet.java
│   │   │           │   ├── MovieServlet.java
│   │   │           │   └── RegisterServlet.java
│   │   │           └── util/         # Utilities
│   │   │               ├── DatabaseInitializer.java
│   │   │               └── MongoDBConnection.java
│   │   └── webapp/
│   │       ├── css/
│   │       │   └── style.css
│   │       ├── WEB-INF/
│   │       │   └── web.xml
│   │       ├── admin-dashboard.jsp
│   │       ├── admin-login.jsp
│   │       ├── booking-details.jsp
│   │       ├── home.jsp
│   │       ├── index.jsp
│   │       ├── login.jsp
│   │       ├── payment.jsp
│   │       ├── register.jsp
│   │       ├── seat-selection.jsp
│   │       └── ticket.jsp
│   └── pom.xml
```

## 🎯 Usage Flow

1. **User Registration/Login**
   - New users register via registration page
   - Existing users login with credentials

2. **Browse Movies**
   - View all available movies with details
   - Watch trailers on YouTube

3. **Book Tickets**
   - Select a movie
   - Choose show date and time
   - Select number of seats
   - Pick seats from interactive seat map

4. **Make Payment**
   - Choose payment method
   - Complete booking

5. **Get E-Ticket**
   - Receive booking confirmation
   - Print or save digital ticket

6. **Admin Access**
   - Login to admin portal
   - View statistics and bookings
   - Manage system data

## 📊 Database Collections

### users
```json
{
  "_id": ObjectId,
  "username": String,
  "email": String,
  "password": String (hashed),
  "role": String ("user" or "admin")
}
```

### movies
```json
{
  "_id": ObjectId,
  "title": String,
  "genre": String,
  "duration": String,
  "rating": String,
  "price": Double,
  "posterUrl": String,
  "trailerUrl": String,
  "description": String
}
```

### bookings
```json
{
  "_id": ObjectId,
  "bookingId": String,
  "movieTitle": String,
  "customerName": String,
  "customerEmail": String,
  "showDate": Date,
  "showTime": String,
  "seats": Array[String],
  "numberOfSeats": Integer,
  "totalPrice": Double,
  "status": String,
  "paymentMethod": String,
  "bookingDate": Date,
  "location": String
}
```

## 🎨 UI Features

- Modern gradient backgrounds
- Responsive design
- Interactive seat selection
- Animated hover effects
- Professional booking interface
- Print-ready e-tickets
- Admin statistics dashboard

## 🔧 Troubleshooting

### MongoDB Connection Issues
- Ensure MongoDB is running: `mongod`
- Check connection string in `MongoDBConnection.java`

### Tomcat Deployment Issues
- Check Tomcat logs in `logs/catalina.out`
- Verify port 8080 is available
- Ensure WAR file is in webapps directory

### Build Issues
- Run `mvn clean install` to rebuild
- Check Java version: `java -version`
- Verify Maven installation: `mvn -version`

## 📝 Notes

- Default MongoDB connection: `mongodb://localhost:27017`
- Default database name: `cinema_booking`
- Default Tomcat port: `8082`
- All passwords are securely hashed using BCrypt

## 🎓 Project Information

This is a complete Object-Oriented Analysis and Design (OOAD) project implementing all core software engineering principles:
- MVC Architecture
- DAO Pattern
- Servlet-based request handling
- Session management
- Database integration
- Security best practices

## 📞 Support

For issues or questions about the project, check:
1. MongoDB is running
2. Tomcat is started
3. Project is built successfully
4. Database is initialized

---

**Developed for OOAD Course Project**
