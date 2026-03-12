# Cinema Booking System - Quick Start Script

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Cinema Booking System - Quick Start" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if MongoDB is running
Write-Host "Checking MongoDB connection..." -ForegroundColor Yellow
try {
    $mongoTest = Test-Connection localhost -Port 27017 -Count 1 -ErrorAction Stop
    Write-Host "✓ MongoDB is running" -ForegroundColor Green
} catch {
    Write-Host "✗ MongoDB is not running!" -ForegroundColor Red
    Write-Host "Please start MongoDB and try again." -ForegroundColor Red
    Write-Host "To start MongoDB, run: mongod" -ForegroundColor Yellow
    exit
}

# Check if Maven is installed
Write-Host ""
Write-Host "Checking Maven installation..." -ForegroundColor Yellow
try {
    $mvnVersion = mvn -version 2>&1
    if ($mvnVersion -match "Apache Maven") {
        Write-Host "✓ Maven is installed" -ForegroundColor Green
    }
} catch {
    Write-Host "✗ Maven is not installed!" -ForegroundColor Red
    Write-Host "Please install Maven and try again." -ForegroundColor Red
    exit
}

# Check if Java is installed
Write-Host ""
Write-Host "Checking Java installation..." -ForegroundColor Yellow
try {
    $javaVersion = java -version 2>&1
    if ($javaVersion -match "version") {
        Write-Host "✓ Java is installed" -ForegroundColor Green
    }
} catch {
    Write-Host "✗ Java is not installed!" -ForegroundColor Red
    Write-Host "Please install Java JDK 11 or higher and try again." -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Building the project..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Build the project
mvn clean package

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ Build successful!" -ForegroundColor Green
    Write-Host ""
    
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Initializing Database..." -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    
    # Initialize database
    mvn exec:java -Dexec.mainClass="com.cinema.util.DatabaseInitializer"
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "Setup Complete!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next Steps:" -ForegroundColor Yellow
    Write-Host "1. Deploy the WAR file (target/cinema-booking.war) to Tomcat" -ForegroundColor White
    Write-Host "2. Start Tomcat server" -ForegroundColor White
    Write-Host "3. Access the application at: http://localhost:8080/cinema-booking/" -ForegroundColor White
    Write-Host ""
    Write-Host "Default Credentials:" -ForegroundColor Yellow
    Write-Host "Admin - Username: admin, Password: admin123" -ForegroundColor White
    Write-Host "User  - Username: nithin, Password: nithin123" -ForegroundColor White
    Write-Host ""
    Write-Host "WAR file location: target/cinema-booking.war" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "✗ Build failed!" -ForegroundColor Red
    Write-Host "Please check the error messages above." -ForegroundColor Red
}
