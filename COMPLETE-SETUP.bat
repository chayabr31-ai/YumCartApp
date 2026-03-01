@echo off
REM ========================================
REM YumCart - Complete Automated Setup
REM This script does EVERYTHING automatically
REM ========================================

setlocal enabledelayedexpansion
color 0A

echo.
echo ========================================
echo   YumCart - Complete Setup and Run
echo   Food Delivery Application
echo ========================================
echo.

REM ========================================
REM Step 1: Check Prerequisites
REM ========================================
echo [STEP 1/6] Checking prerequisites...
echo.

REM Check Java
where java >nul 2>&1
if errorlevel 1 (
    color 0C
    echo [ERROR] Java not found!
    echo.
    echo Please install Java JDK 17+ from:
    echo https://adoptium.net/
    echo.
    echo After installation, restart this script.
    pause
    exit /b 1
)
echo [OK] Java found
java -version 2>&1 | findstr /i "version"
echo.

REM Check MySQL
echo [STEP 2/6] Checking MySQL...
mysql --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] MySQL command not in PATH
    echo Trying common MySQL locations...
    
    set MYSQL_FOUND=0
    for %%P in (
        "C:\Program Files\MySQL\MySQL Server 8.0\bin"
        "C:\Program Files\MySQL\MySQL Server 8.1\bin"
        "C:\xampp\mysql\bin"
        "C:\wamp64\bin\mysql\mysql8.0.xx\bin"
    ) do (
        if exist %%P\mysql.exe (
            set "PATH=%%P;%PATH%"
            set MYSQL_FOUND=1
            echo [OK] Found MySQL at %%P
            goto :mysql_found
        )
    )
    
    if !MYSQL_FOUND!==0 (
        echo [WARNING] MySQL not found automatically
        echo Please ensure MySQL is installed and running
        echo.
    )
)
:mysql_found

REM ========================================
REM Step 3: Database Setup
REM ========================================
echo.
echo [STEP 3/6] Setting up MySQL database...
echo.

set MYSQL_PASSWORD=Mysql@123
set MYSQL_USER=root

echo Creating database 'yumcartdb'...
mysql -u %MYSQL_USER% -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul
if errorlevel 1 (
    echo [WARNING] Could not create database automatically
    echo Database might already exist or MySQL needs manual setup
    echo Continuing anyway...
) else (
    echo [OK] Database created successfully
)

REM ========================================
REM Step 4: Update Configuration
REM ========================================
echo.
echo [STEP 4/6] Updating configuration files...
echo.

REM Update application.properties
powershell -Command "$pwd = 'Mysql@123'; $file = 'src\main\resources\application.properties'; if (Test-Path $file) { $content = Get-Content $file; $content = $content -replace 'spring.datasource.password=.*', ('spring.datasource.password=' + $pwd); $content | Set-Content $file; Write-Host '[OK] application.properties updated' } else { Write-Host '[WARNING] application.properties not found' }"

REM Update context.xml
powershell -Command "$pwd = 'Mysql@123'; $file = 'src\main\webapp\META-INF\context.xml'; if (Test-Path $file) { $content = Get-Content $file; $content = $content -replace 'password=\"[^\"]*\"', ('password=\"' + $pwd + '\"'); $content | Set-Content $file; Write-Host '[OK] context.xml updated' } else { Write-Host '[WARNING] context.xml not found' }"

echo [OK] Configuration files updated
echo.

REM ========================================
REM Step 5: Download Maven Wrapper (if needed)
REM ========================================
echo [STEP 5/6] Preparing Maven wrapper...
echo.

if not exist ".mvn\wrapper\maven-wrapper.jar" (
    echo Downloading Maven wrapper...
    powershell -Command "New-Item -ItemType Directory -Force -Path '.mvn\wrapper' | Out-Null; Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar' -OutFile '.mvn\wrapper\maven-wrapper.jar' -ErrorAction SilentlyContinue"
    if exist ".mvn\wrapper\maven-wrapper.jar" (
        echo [OK] Maven wrapper downloaded
    ) else (
        echo [WARNING] Could not download Maven wrapper
        echo Will try to use system Maven if available
    )
) else (
    echo [OK] Maven wrapper already exists
)

REM ========================================
REM Step 6: Build and Run
REM ========================================
echo.
echo [STEP 6/6] Building and starting application...
echo.
echo ========================================
echo   Starting YumCart Application
echo ========================================
echo.
echo This will:
echo   - Download Maven (first time only, ~5MB)
echo   - Download dependencies (~50MB first time)
echo   - Build the application
echo   - Start embedded Tomcat server
echo.
echo Application will be available at:
echo   http://localhost:8080
echo.
echo Login credentials:
echo   Customer: customer / customer123
echo   Admin: admin / admin123
echo   Owner: owner / owner123
echo.
echo Press Ctrl+C to stop the server
echo.
echo ========================================
echo.

timeout /t 3 /nobreak >nul

REM Run the application
if exist "mvnw.cmd" (
    call mvnw.cmd spring-boot:run
) else if exist "mvnw" (
    call mvnw spring-boot:run
) else (
    echo [ERROR] Maven wrapper not found!
    echo Please ensure mvnw.cmd exists in the project root
    pause
    exit /b 1
)

pause
