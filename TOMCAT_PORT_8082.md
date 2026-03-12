# ⚙️ Tomcat Port Configuration - Change to 8082

## Quick Guide to Change Tomcat Port from 8080 to 8082

### Method 1: Edit server.xml (Recommended)

1. **Locate server.xml**
   ```
   C:\apache-tomcat-9.x\conf\server.xml
   ```

2. **Open in text editor** (Notepad, VS Code, etc.)

3. **Find the Connector tag** (around line 69-70):
   ```xml
   <Connector port="8080" protocol="HTTP/1.1"
              connectionTimeout="20000"
              redirectPort="8443" />
   ```

4. **Change 8080 to 8082**:
   ```xml
   <Connector port="8082" protocol="HTTP/1.1"
              connectionTimeout="20000"
              redirectPort="8443" />
   ```

5. **Save the file**

6. **Restart Tomcat**
   ```powershell
   # Stop Tomcat
   C:\apache-tomcat-9.x\bin\shutdown.bat
   
   # Wait 3-5 seconds
   
   # Start Tomcat
   C:\apache-tomcat-9.x\bin\startup.bat
   ```

### Method 2: Set CATALINA_OPTS Environment Variable

1. **Before starting Tomcat, set the port**:
   ```powershell
   set CATALINA_OPTS=-Dport.http=8082
   ```

2. **Then start Tomcat**:
   ```powershell
   C:\apache-tomcat-9.x\bin\startup.bat
   ```

---

## ✅ Verify Port Change

1. **Check Tomcat logs**:
   ```
   C:\apache-tomcat-9.x\logs\catalina.out
   ```
   Look for: `Tomcat started on port(s): 8082`

2. **Test in browser**:
   ```
   http://localhost:8082/
   ```
   You should see Tomcat's home page

3. **Access your application**:
   ```
   http://localhost:8082/cinema-booking/
   ```

---

## 🔍 Check What's Using Port 8080

If you want to see what's on port 8080:

```powershell
netstat -ano | findstr :8080
```

This shows which process is using port 8080.

---

## 📝 Updated URLs for Your Cinema Booking System

After changing Tomcat to port 8082:

- **User Portal:** http://localhost:8082/cinema-booking/
- **Admin Portal:** http://localhost:8082/cinema-booking/admin-login.jsp
- **Home Page:** http://localhost:8082/cinema-booking/home.jsp

---

## 🚀 Complete Setup with Port 8082

1. **Start MongoDB**
   ```powershell
   mongod
   ```

2. **Build Project**
   ```powershell
   cd "c:\Users\akila\Downloads\ooad eruthi"
   mvn clean package
   ```

3. **Initialize Database**
   ```powershell
   mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
   ```

4. **Configure Tomcat Port to 8082** (see Method 1 above)

5. **Deploy WAR file**
   ```powershell
   copy target\cinema-booking.war C:\apache-tomcat-9.x\webapps\
   ```

6. **Start Tomcat**
   ```powershell
   C:\apache-tomcat-9.x\bin\startup.bat
   ```

7. **Access Application**
   ```
   http://localhost:8082/cinema-booking/
   ```

---

## ✅ All Set!

Your Cinema Booking System will now run on **port 8082** instead of 8080!

**Login Credentials:**
- Admin: admin / admin123
- User: nithin / nithin123

---

## 💡 Pro Tip

If you have multiple Tomcat instances, you can run them on different ports:
- Tomcat 1: Port 8080 (other project)
- Tomcat 2: Port 8082 (cinema booking)
- Tomcat 3: Port 8083 (future projects)

Just edit each Tomcat's `server.xml` with a different port number!
