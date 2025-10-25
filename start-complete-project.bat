@echo off
echo ========================================
echo    VemgalMart Complete E-Commerce
echo    Starting Full Stack Application
echo ========================================
echo.

echo [1/4] Starting MySQL Database...
echo Please ensure MySQL is running on port 3306
echo Database: vemgalmart_db
echo Username: root
echo Password: [Your MySQL Password]
echo.

echo [2/4] Starting Spring Boot Backend...
echo Backend will run on: http://localhost:8080
echo API Documentation: http://localhost:8080/api
echo.

cd vemgal-mart-backend
echo Starting Spring Boot application...
mvn spring-boot:run
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to start Spring Boot backend!
    echo Please check:
    echo 1. Java 17 is installed and JAVA_HOME is set
    echo 2. Maven is installed and MAVEN_HOME is set
    echo 3. MySQL is running and database exists
    echo 4. Database credentials in application.properties
    echo.
    pause
    exit /b 1
)

echo.
echo [3/4] Backend started successfully!
echo.

echo [4/4] Frontend is ready!
echo Open index.html in your browser or use a local server:
echo.
echo Option 1: Double-click index.html
echo Option 2: Use Live Server extension in VS Code
echo Option 3: Use Python: python -m http.server 8000
echo Option 4: Use Node.js: npx http-server
echo.

echo ========================================
echo    VemgalMart is now running!
echo ========================================
echo.
echo Frontend: http://localhost:8000 (or file://)
echo Backend:  http://localhost:8080
echo Database: localhost:3306/vemgalmart_db
echo.
echo Default Admin Login:
echo Email: admin@vemgalmart.com
echo Password: admin123
echo.
echo Default Customer Login:
echo Email: john@example.com
echo Password: password123
echo.
pause
