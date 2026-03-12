@echo off
echo ========================================
echo Cinema Booking System - Auto Deploy
echo ========================================
echo.

REM Set your Tomcat directory here
set TOMCAT_HOME=C:\apache-tomcat-9.0.95

REM Check if Tomcat directory exists
if not exist "%TOMCAT_HOME%" (
    echo [ERROR] Tomcat directory not found: %TOMCAT_HOME%
    echo Please update TOMCAT_HOME in this script.
    echo.
    pause
    exit /b 1
)

REM Check if WAR file exists
if not exist "target\cinema-booking.war" (
    echo [ERROR] WAR file not found!
    echo Please run: mvn clean package
    echo.
    pause
    exit /b 1
)

echo [INFO] Found Tomcat at: %TOMCAT_HOME%
echo [INFO] Found WAR file: target\cinema-booking.war
echo.

REM Stop Tomcat if running
echo Stopping Tomcat (if running)...
call "%TOMCAT_HOME%\bin\shutdown.bat" >nul 2>&1
timeout /t 3 >nul

REM Delete old deployment
echo Removing old deployment...
if exist "%TOMCAT_HOME%\webapps\cinema-booking" (
    rmdir /s /q "%TOMCAT_HOME%\webapps\cinema-booking"
)
if exist "%TOMCAT_HOME%\webapps\cinema-booking.war" (
    del "%TOMCAT_HOME%\webapps\cinema-booking.war"
)

REM Copy new WAR file
echo Deploying new WAR file...
copy "target\cinema-booking.war" "%TOMCAT_HOME%\webapps\" >nul

REM Start Tomcat
echo Starting Tomcat...
start "" "%TOMCAT_HOME%\bin\startup.bat"

echo.
echo ========================================
echo Deployment Complete!
echo ========================================
echo.
echo Tomcat is starting...
echo Wait 10-15 seconds for deployment to complete.
echo.
echo Then access your application at:
echo http://localhost:8082/cinema-booking/
echo.
echo Admin Login:
echo http://localhost:8082/cinema-booking/admin-login.jsp
echo Username: admin
echo Password: admin123
echo.
pause
