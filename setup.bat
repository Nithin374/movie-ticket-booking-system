@echo off
echo ========================================
echo Cinema Booking System - Quick Start
echo ========================================
echo.

echo Checking prerequisites...
echo.

REM Check MongoDB
echo Checking MongoDB...
netstat -an | find "27017" >nul
if errorlevel 1 (
    echo [ERROR] MongoDB is not running on port 27017
    echo Please start MongoDB and try again.
    pause
    exit /b 1
) else (
    echo [OK] MongoDB is running
)
echo.

REM Check Maven
echo Checking Maven...
mvn -version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Maven is not installed
    echo Please install Maven and add it to PATH
    pause
    exit /b 1
) else (
    echo [OK] Maven is installed
)
echo.

REM Check Java
echo Checking Java...
java -version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Java is not installed
    echo Please install Java JDK 11 or higher
    pause
    exit /b 1
) else (
    echo [OK] Java is installed
)
echo.

echo ========================================
echo Building the project...
echo ========================================
echo.

call mvn clean package

if errorlevel 1 (
    echo.
    echo [ERROR] Build failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Initializing Database...
echo ========================================
echo.

call mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next Steps:
echo 1. Deploy target/cinema-booking.war to Tomcat webapps folder
echo 2. Start Tomcat server
echo 3. Access: http://localhost:8082/cinema-booking/
echo.
echo Default Credentials:
echo Admin - Username: admin, Password: admin123
echo User  - Username: nithin, Password: nithin123
echo.
echo WAR file location: target\cinema-booking.war
echo.
pause
