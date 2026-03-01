@echo off
REM YumCart - Build WAR and Deploy to Tomcat
REM Fully automated build and deployment

setlocal enabledelayedexpansion

echo ========================================
echo YumCart - Build and Deploy to Tomcat
echo ========================================
echo.

REM Check Java
where java >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java not found. Please install JDK 17+.
    pause
    exit /b 1
)

REM Get Tomcat path
if "%CATALINA_HOME%"=="" (
    echo Tomcat path not set in CATALINA_HOME environment variable.
    echo.
    set /p CATALINA_HOME="Enter Tomcat installation path (e.g., C:\apache-tomcat-10.1.20): "
    if "!CATALINA_HOME!"=="" (
        echo ERROR: Tomcat path required.
        pause
        exit /b 1
    )
)

REM Verify Tomcat exists
if not exist "!CATALINA_HOME!\bin\startup.bat" (
    echo ERROR: Tomcat not found at: !CATALINA_HOME!
    pause
    exit /b 1
)

REM Get MySQL password
set /p MYSQL_PASSWORD="Enter MySQL root password (or press Enter for 'Mysql@123'): "
if "!MYSQL_PASSWORD!"=="" set MYSQL_PASSWORD=Mysql@123

REM Update application.properties
echo.
echo Updating MySQL password in application.properties...
powershell -Command "(Get-Content 'src\main\resources\application.properties') -replace 'spring.datasource.password=root', 'spring.datasource.password=!MYSQL_PASSWORD!' | Set-Content 'src\main\resources\application.properties'"

REM Create database
echo.
echo Creating MySQL database...
mysql -u root -p!MYSQL_PASSWORD! -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul
if errorlevel 1 (
    echo WARNING: Could not create database. Please create manually.
)

REM Build WAR
echo.
echo ========================================
echo Building WAR file...
echo ========================================
echo.
call mvnw.cmd clean package -Ptomcat
if errorlevel 1 (
    echo.
    echo ERROR: Build failed!
    pause
    exit /b 1
)

REM Check WAR exists
if not exist "target\yumcart-1.0.0.war" (
    echo ERROR: WAR file not found after build!
    pause
    exit /b 1
)

REM Stop Tomcat
echo.
echo Stopping Tomcat...
call "!CATALINA_HOME!\bin\shutdown.bat" 2>nul
timeout /t 3 /nobreak >nul

REM Deploy WAR
echo.
echo Deploying WAR to Tomcat...
copy /Y "target\yumcart-1.0.0.war" "!CATALINA_HOME!\webapps\yumcart.war"
if errorlevel 1 (
    echo ERROR: Failed to copy WAR file!
    pause
    exit /b 1
)

REM Start Tomcat
echo.
echo Starting Tomcat...
call "!CATALINA_HOME!\bin\startup.bat"

echo.
echo ========================================
echo Deployment Complete!
echo ========================================
echo.
echo Application URL: http://localhost:8080/yumcart
echo.
echo Login credentials:
echo   Customer: customer / customer123
echo   Admin: admin / admin123
echo.
echo Press any key to open in browser...
pause >nul

start http://localhost:8080/yumcart
