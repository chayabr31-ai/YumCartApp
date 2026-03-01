@echo off
REM YumCart - Complete Setup and Run Script
REM This script sets up MySQL database and runs the application

setlocal enabledelayedexpansion

echo ========================================
echo YumCart - Complete Setup and Run
echo ========================================
echo.

REM Check Java
where java >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java not found. Please install JDK 17+ and add to PATH.
    pause
    exit /b 1
)

echo [1/4] Checking Java...
java -version
echo.

REM Check MySQL
echo [2/4] Checking MySQL connection...
mysql --version >nul 2>&1
if errorlevel 1 (
    echo WARNING: MySQL command not found in PATH.
    echo Please ensure MySQL is installed and running.
    echo.
    set /p MYSQL_PATH="Enter MySQL bin path (e.g., C:\Program Files\MySQL\MySQL Server 8.0\bin) or press Enter to skip: "
    if not "!MYSQL_PATH!"=="" (
        set "PATH=!MYSQL_PATH!;%PATH%"
    )
)

REM Read MySQL password
set /p MYSQL_PASSWORD="Enter MySQL root password (or press Enter for 'Mysql@123'): "
if "!MYSQL_PASSWORD!"=="" (
    set MYSQL_PASSWORD=Mysql@123
)
set MYSQL_CMD=mysql -u root -p!MYSQL_PASSWORD!

REM Create database
echo.
echo [3/4] Creating database...
%MYSQL_CMD% -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul
if errorlevel 1 (
    echo WARNING: Could not create database automatically.
    echo Please create it manually:
    echo   mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    echo.
    set /p CONTINUE="Press Enter to continue anyway..."
) else (
    echo Database created successfully!
)

REM Update application.properties with MySQL password
echo.
echo [4/4] Updating application.properties...
if not "!MYSQL_PASSWORD!"=="" (
    powershell -Command "$pwd = '!MYSQL_PASSWORD!'; $content = Get-Content 'src\main\resources\application.properties'; $content = $content -replace 'spring.datasource.password=.*', ('spring.datasource.password=' + $pwd); $content | Set-Content 'src\main\resources\application.properties'"
    echo MySQL password updated in application.properties
)

REM Build and run
echo.
echo ========================================
echo Building and starting YumCart...
echo ========================================
echo.
echo This will:
echo   1. Download Maven (first time only)
echo   2. Build the WAR file
echo   3. Start embedded Tomcat
echo.
echo Open http://localhost:8080 when ready
echo.
pause

call mvnw.cmd spring-boot:run

pause
