# 🎬 Cinema Booking System - Complete Setup Guide

## ✅ Project Status: READY TO DEPLOY

Your Cinema Booking System has been successfully built! The WAR file is ready for deployment.

---

## 📦 What's Included

### ✨ All Modules Implemented:

1. ✅ **User Authentication Module**
   - User registration and login
   - Admin authentication with separate portal
   - Secure password hashing (BCrypt)
   - Session management

2. ✅ **Movie and Show Management**
   - 8 pre-loaded movies with details
   - Movie posters and information
   - Watch trailer links
   - Show time management

3. ✅ **Seat Selection and Booking**
   - Interactive seat map (7 rows × 10 seats)
   - Real-time seat availability
   - Visual seat status (Available/Selected/Occupied)
   - Multiple seat selection

4. ✅ **Payment and E-Ticket Generation**
   - 4 payment methods (Card/UPI/Wallet/Net Banking)
   - Digital ticket generation
   - Unique booking ID
   - Printable e-tickets

5. ✅ **Admin Dashboard**
   - Total bookings count
   - Total revenue tracking
   - Active movies count
   - Seats booked statistics
   - Recent bookings table

6. ✅ **MongoDB Connectivity**
   - Database: cinema_booking
   - Collections: users, movies, bookings
   - Connection: mongodb://localhost:27017

---

## 🚀 Quick Start Guide

### Step 1: Start MongoDB

Make sure MongoDB is running on your system:

```powershell
# Check if MongoDB is running
netstat -an | findstr "27017"

# If not running, start MongoDB
mongod
```

### Step 2: Initialize Database

Run the database initialization to create admin user and sample movies:

```powershell
cd "c:\Users\akila\Downloads\ooad eruthi"
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
```

**This creates:**
- Admin user: `admin` / `admin123`
- Sample user: `nithin` / `nithin123`
- 8 movies with full details

### Step 3: Deploy to Tomcat

**Option A - Manual Deployment:**

1. Locate your WAR file:
   ```
   c:\Users\akila\Downloads\ooad eruthi\target\cinema-booking.war
   ```

2. Copy it to Tomcat's webapps folder:
   ```
   C:\apache-tomcat-9.x\webapps\
   ```

3. Start Tomcat:
   ```powershell
   cd C:\apache-tomcat-9.x\bin
   .\startup.bat
   ```

**Option B - Using Script:**

Simply double-click `setup.bat` in the project root folder!

---

## 🌐 Accessing the Application

Once Tomcat is running, open your browser:

### 🎭 User Interface
**URL:** http://localhost:8082/cinema-booking/

**Features:**
- Login/Register
- Browse 8 movies
- Book tickets
- Select seats
- Make payment
- Get e-ticket

### 🔐 Admin Portal
**URL:** http://localhost:8082/cinema-booking/admin-login.jsp

**Login:**
- Username: `admin`
- Password: `admin123`

**Features:**
- View statistics dashboard
- Monitor bookings
- Track revenue
- Manage system

---

## 🎨 User Interface Highlights

### Login Page
- Clean, modern design
- Gradient background (purple theme)
- Admin portal link
- Registration option

### Home Page
- Movie grid layout
- 8 movies with posters
- Movie details (genre, duration, rating, price)
- "Book Now" and "Watch Trailer" buttons
- Logout option

### Booking Flow
1. **Movie Selection** → Choose movie
2. **Booking Details** → Select date, time, and number of seats
3. **Seat Selection** → Interactive seat map with visual feedback
4. **Payment** → Choose payment method (4 options)
5. **E-Ticket** → Digital ticket with all booking details

### Admin Dashboard
- 4 statistics cards (Bookings, Revenue, Movies, Seats)
- Recent bookings table
- Professional green color scheme
- Tabbed interface

---

## 📊 Pre-loaded Movies

1. **Avatar: The Way of Water** - Sci-Fi/Adventure - ₹350
2. **Spider-Man: Across the Spider-Verse** - Animation/Action - ₹300
3. **The Super Mario Bros. Movie** - Animation/Comedy - ₹250
4. **Oppenheimer** - Biography/Drama - ₹400
5. **The Little Mermaid** - Fantasy/Musical - ₹280
6. **John Wick: Chapter 4** - Action/Thriller - ₹380
7. **Fast X** - Action/Crime - ₹350
8. **Guardians of the Galaxy Vol. 3** - Action/Adventure - ₹320

Each movie includes:
- High-quality poster URL
- YouTube trailer link
- Full description
- Genre, duration, rating, and price

---

## 🔧 Technical Details

### Technologies
- **Backend:** Java 11, JSP, Servlets
- **Database:** MongoDB 5.0+
- **Build Tool:** Maven 3.9+
- **Server:** Apache Tomcat 9.0+
- **Security:** BCrypt password hashing
- **JSON:** Gson library

### Database Collections

**users:**
```json
{
  "username": "admin",
  "email": "admin@cinema.com",
  "password": "[hashed]",
  "role": "admin"
}
```

**movies:**
```json
{
  "title": "Movie Name",
  "genre": "Genre",
  "duration": "2h 30min",
  "rating": "PG-13",
  "price": 350.0,
  "posterUrl": "URL",
  "trailerUrl": "YouTube URL"
}
```

**bookings:**
```json
{
  "bookingId": "abc123",
  "movieTitle": "Movie Name",
  "customerName": "User",
  "showDate": "2025-12-08",
  "showTime": "07:00 PM",
  "seats": ["A1", "A2"],
  "numberOfSeats": 2,
  "totalPrice": 700,
  "status": "CONFIRMED",
  "paymentMethod": "UPI"
}
```

---

## 🎯 Testing the Application

### Test User Flow:
1. Go to http://localhost:8082/cinema-booking/
2. Click "Join the Experience" to register
3. Create account with:
   - Username: `testuser`
   - Email: `test@email.com`
   - Password: `test123`
4. Login with new credentials
5. Browse movies and click "Book Now"
6. Select date, time, and seats
7. Choose seats from the seat map
8. Select payment method
9. Confirm booking and get e-ticket

### Test Admin Flow:
1. Go to http://localhost:8082/cinema-booking/admin-login.jsp
2. Login with:
   - Username: `admin`
   - Password: `admin123`
3. View dashboard statistics
4. Check recent bookings table
5. Verify all data is displaying correctly

---

## 🛠️ Troubleshooting

### Problem: MongoDB not connecting
**Solution:**
```powershell
# Check if MongoDB is running
Get-Process mongod -ErrorAction SilentlyContinue

# If not, start it
mongod
```

### Problem: Port 8082 already in use
**Solution:**
- Stop other applications using port 8082
- Or change Tomcat port in `server.xml`

### Problem: Build fails
**Solution:**
```powershell
# Clean and rebuild
mvn clean install -U

# Check Java version
java -version  # Should be 11+

# Check Maven version
mvn -version  # Should be 3.6+
```

### Problem: Pages not displaying correctly
**Solution:**
- Clear browser cache
- Ensure CSS file is loaded: Check browser console (F12)
- Verify WAR extracted properly in Tomcat webapps

### Problem: Database initialization fails
**Solution:**
```powershell
# Delete and recreate database
mongo
> use cinema_booking
> db.dropDatabase()
> exit

# Run initializer again
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
```

---

## 📱 Features in Detail

### Seat Selection
- **Total Seats:** 70 (7 rows × 10 columns)
- **Seat Labels:** A1-A10, B1-B10, ... G1-G10
- **Colors:**
  - White = Available
  - Orange = Selected
  - Gray = Occupied
- **Visual Screen Display** at top

### Payment Options
1. **Credit/Debit Card** - Card icon 💳
2. **UPI** - Mobile icon 📱
3. **Wallet** - Apple icon 🍎
4. **Net Banking** - Bank icon 🏦

### E-Ticket Details
- Booking ID (8 characters)
- Movie name and details
- Show date and time
- Location (PVR Cinemas, Forum Mall)
- Seat numbers
- Total amount paid
- Payment method
- Booking status (CONFIRMED)
- Print button

---

## 📁 Project Files

```
ooad eruthi/
├── pom.xml                         # Maven configuration
├── README.md                       # Main documentation
├── DEPLOYMENT_GUIDE.md            # This file
├── setup.bat                       # Windows setup script
├── setup.ps1                       # PowerShell setup script
├── src/
│   └── main/
│       ├── java/com/cinema/
│       │   ├── dao/               # Database operations
│       │   ├── model/             # Data models
│       │   ├── servlet/           # Request handlers
│       │   └── util/              # Utilities
│       └── webapp/
│           ├── css/style.css      # Styling (matches your UI)
│           ├── *.jsp              # All pages
│           └── WEB-INF/web.xml
└── target/
    └── cinema-booking.war         # Deployable file
```

---

## 🎓 Project Highlights

✅ **Complete OOAD Implementation**
- MVC Architecture
- DAO Pattern
- Service Layer
- Proper separation of concerns

✅ **Security Best Practices**
- Password hashing (BCrypt)
- Session management
- Role-based access control
- SQL injection prevention (using MongoDB)

✅ **Professional UI/UX**
- Matches your provided images
- Responsive design
- Modern gradient themes
- Smooth animations
- Interactive elements

✅ **Full Functionality**
- All 6 modules working
- Database connectivity
- Real-time seat tracking
- E-ticket generation
- Admin dashboard

---

## 📞 Quick Reference

### Default URLs
- **Application:** http://localhost:8082/cinema-booking/
- **Admin Login:** http://localhost:8082/cinema-booking/admin-login.jsp

### Default Credentials
- **Admin:** admin / admin123
- **User:** nithin / nithin123

### MongoDB
- **Connection:** mongodb://localhost:27017
- **Database:** cinema_booking
- **Collections:** users, movies, bookings

### Important Files
- **WAR File:** target/cinema-booking.war
- **Build Command:** mvn clean package
- **Database Init:** mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"

---

## ✅ Deployment Checklist

- [ ] MongoDB is installed and running
- [ ] Java JDK 11+ is installed
- [ ] Maven is installed
- [ ] Apache Tomcat 9+ is installed
- [ ] Project is built (WAR file exists)
- [ ] Database is initialized (users and movies created)
- [ ] WAR file is copied to Tomcat webapps
- [ ] Tomcat is started
- [ ] Application is accessible at localhost:8082
- [ ] Admin login works
- [ ] User registration works
- [ ] Movie booking works
- [ ] E-ticket generation works

---

## 🎉 You're All Set!

Your Cinema Booking System is ready to use! Open your browser and start booking movies!

**Need help?** Check the troubleshooting section or README.md file.

---

**Project Created:** December 2025  
**Status:** Production Ready ✅
