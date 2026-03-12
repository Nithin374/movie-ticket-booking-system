# 🚀 Quick Deploy - Cinema Booking System (No Tomcat Install Needed!)

## Option 1: Run with Maven Tomcat Plugin (EASIEST!)

You don't need to install Tomcat separately! Maven can run it for you.

### Step 1: Initialize Database
```powershell
cd "c:\Users\akila\Downloads\ooad eruthi"
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
```

### Step 2: Run with Embedded Tomcat
```powershell
mvn clean package
mvn org.apache.tomcat.maven:tomcat7-maven-plugin:2.2:run -Dmaven.tomcat.port=8082
```

### Step 3: Access Your Application
Open browser and go to:
- **User Portal:** http://localhost:8082/cinema-booking/
- **Admin Portal:** http://localhost:8082/cinema-booking/admin-login.jsp

**Login:**
- Admin: admin / admin123
- User: nithin / nithin123

---

## Option 2: Download & Install Tomcat

If Option 1 doesn't work, here's how to install Tomcat:

### Step 1: Download Tomcat 9
1. Go to: https://tomcat.apache.org/download-90.cgi
2. Download: **"32-bit/64-bit Windows Service Installer (pgp, sha512)"**
3. Or download: **"64-bit Windows zip"** if you prefer manual setup

### Step 2: Install Tomcat
**If using installer:**
- Run the .exe file
- Install to `C:\Program Files\Apache Software Foundation\Tomcat 9.0`
- Set port to **8082** during installation
- Install as service

**If using ZIP:**
- Extract to `C:\apache-tomcat-9.0.95`
- Edit `conf\server.xml` and change port from 8080 to 8082

### Step 3: Change Port to 8082
Edit `C:\apache-tomcat-9.0.xx\conf\server.xml`:

Find:
```xml
<Connector port="8080" protocol="HTTP/1.1"
```

Change to:
```xml
<Connector port="8082" protocol="HTTP/1.1"
```

### Step 4: Deploy Your Application
```powershell
# Copy WAR file
copy "c:\Users\akila\Downloads\ooad eruthi\target\cinema-booking.war" "C:\apache-tomcat-9.0.xx\webapps\"

# Start Tomcat
C:\apache-tomcat-9.0.xx\bin\startup.bat
```

### Step 5: Access Application
```
http://localhost:8082/cinema-booking/
```

---

## 🔍 Troubleshooting

### "Connection Refused" Error
**Cause:** Server is not running

**Solution:** 
1. Make sure MongoDB is running (check with `netstat -ano | findstr :27017`)
2. Make sure Tomcat/server is running (check with `netstat -ano | findstr :8082`)
3. Check Tomcat logs at `C:\apache-tomcat-9.0.xx\logs\catalina.out`

### "404 Not Found" Error
**Cause:** Application not deployed

**Solution:**
1. Check if `cinema-booking.war` exists in Tomcat's `webapps` folder
2. Wait 10-15 seconds for Tomcat to extract the WAR file
3. Check if `webapps\cinema-booking` folder was created

### MongoDB Not Connected
**Cause:** MongoDB service not running

**Solution:**
```powershell
# Start MongoDB
mongod

# Or if installed as service:
net start MongoDB
```

### Build Failed
**Solution:**
```powershell
# Clean and rebuild
cd "c:\Users\akila\Downloads\ooad eruthi"
mvn clean install -U
```

---

## 🎯 Recommended: Use Maven Plugin (No Tomcat Install)

The easiest way is Option 1 - just run:

```powershell
cd "c:\Users\akila\Downloads\ooad eruthi"

# Initialize database (only needed once)
mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"

# Run the application
mvn clean package
mvn org.apache.tomcat.maven:tomcat7-maven-plugin:2.2:run -Dmaven.tomcat.port=8082
```

Then open: **http://localhost:8082/cinema-booking/**

Press `Ctrl+C` in terminal to stop the server.

---

## ✅ Quick Check

Before accessing the application, verify:

1. **MongoDB is running:**
   ```powershell
   netstat -ano | findstr :27017
   ```
   Should show: `LISTENING`

2. **Server is running on 8082:**
   ```powershell
   netstat -ano | findstr :8082
   ```
   Should show: `LISTENING`

3. **Database is initialized:**
   ```powershell
   # Connect to MongoDB
   mongosh
   
   # Check if data exists
   use cinema_booking
   db.users.countDocuments()  // Should be 2
   db.movies.countDocuments() // Should be 8
   ```

---

## 🎬 Ready to Use!

Once everything is running, access:
- **User Portal:** http://localhost:8082/cinema-booking/
- **Admin Dashboard:** http://localhost:8082/cinema-booking/admin-login.jsp

**Default Login:**
- Admin: `admin` / `admin123`
- User: `nithin` / `nithin123`
