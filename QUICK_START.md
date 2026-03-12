# 🚀 QUICK START - Cinema Booking System

## ⚡ Super Fast Setup (3 Steps)

### 1️⃣ Start MongoDB
```powershell
mongod
```

### 2️⃣ Run Setup
```powershell
# Double-click this file:
setup.bat
```

### 3️⃣ Deploy
```powershell
# Copy this file to Tomcat webapps:
target\cinema-booking.war

# Then start Tomcat
```

---

## 🌐 Access URLs

**User Portal:**
http://localhost:8082/cinema-booking/

**Admin Portal:**
http://localhost:8082/cinema-booking/admin-login.jsp

---

## 🔐 Login Credentials

### Admin
- Username: `admin`
- Password: `admin123`

### User
- Username: `nithin`
- Password: `nithin123`

Or register a new account!

---

## 📋 Quick Commands

### Build Project
```powershell
mvn clean package
```

### Initialize Database
```powershell
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
```

### Check MongoDB
```powershell
netstat -an | findstr "27017"
```

### Start Tomcat (if installed at C:\apache-tomcat-9.x)
```powershell
C:\apache-tomcat-9.x\bin\startup.bat
```

---

## ✅ What You Have

✓ 8 Movies pre-loaded  
✓ User login & registration  
✓ Admin dashboard  
✓ Seat selection (70 seats)  
✓ Payment system (4 methods)  
✓ E-ticket generation  
✓ MongoDB connectivity  

**Status: READY TO USE! 🎬**

---

## 📁 Important Files

- `target\cinema-booking.war` - Deploy this to Tomcat
- `setup.bat` - Builds and initializes everything
- `deploy.bat` - Auto-deploys to Tomcat
- `PROJECT_SUMMARY.md` - Full project details
- `DEPLOYMENT_GUIDE.md` - Complete setup guide

---

## 🛠️ Troubleshooting

### MongoDB not running?
```powershell
mongod
```

### Build failed?
```powershell
mvn clean install -U
```

### Port 8082 in use?
- Stop other apps using port 8082
- Or change Tomcat port

### Database empty?
```powershell
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
```

---

## 🎯 Test Flow

1. Go to http://localhost:8082/cinema-booking/
2. Register new account or login with: `nithin` / `nithin123`
3. Browse 8 movies
4. Click "Book Now"
5. Select date, time, seats
6. Choose payment method
7. Get e-ticket!

### Test Admin
1. Go to http://localhost:8082/cinema-booking/admin-login.jsp
2. Login: `admin` / `admin123`
3. View dashboard statistics
4. Check bookings table

---

## 📞 Need Help?

Check these files:
1. `PROJECT_SUMMARY.md` - Full overview
2. `DEPLOYMENT_GUIDE.md` - Detailed setup
3. `README.md` - Technical docs

---

**🎬 READY TO BOOK MOVIES!**
