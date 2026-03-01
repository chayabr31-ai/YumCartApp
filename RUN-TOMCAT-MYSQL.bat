@echo off
REM ========================================
REM YumCart - Run on Tomcat with MySQL
REM Fully automated setup and deployment
REM ========================================

setlocal enabledelayedexpansion
color 0A

echo.
echo ========================================
echo   YumCart - Tomcat + MySQL Setup
echo ========================================
echo.

REM ========================================
REM Step 1: Check Prerequisites
REM ========================================
echo [STEP 1/7] Checking prerequisites...
echo.

REM Check Java
where java >nul 2>&1
if errorlevel 1 (
    color 0C
    echo [ERROR] Java not found!
    echo Please install Java JDK 17+
    pause
    exit /b 1
)
echo [OK] Java found
java -version 2>&1 | findstr /i "version"
echo.

REM Check MySQL
echo [STEP 2/7] Checking MySQL...
mysql --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] MySQL command not in PATH
    echo Trying to find MySQL...
    for %%P in (
        "C:\Program Files\MySQL\MySQL Server 8.0\bin"
        "C:\Program Files\MySQL\MySQL Server 8.1\bin"
        "C:\xampp\mysql\bin"
    ) do (
        if exist %%P\mysql.exe (
            set "PATH=%%P;%PATH%"
            echo [OK] Found MySQL at %%P
            goto :mysql_found
        )
    )
    echo [WARNING] MySQL not found automatically
) else (
    echo [OK] MySQL command found
)
:mysql_found

REM ========================================
REM Step 3: Setup MySQL Database
REM ========================================
echo.
echo [STEP 3/7] Setting up MySQL database...
echo.

set MYSQL_PASSWORD=Mysql@123
set MYSQL_USER=root

echo Creating database 'yumcartdb'...
mysql -u %MYSQL_USER% -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul
if errorlevel 1 (
    echo [WARNING] Could not create database automatically
    echo Please ensure MySQL is running and password is correct
    echo.
    echo Try manually:
    echo   mysql -u root -pMysql@123 -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    echo.
    set /p CONTINUE="Press Enter to continue anyway..."
) else (
    echo [OK] Database created successfully
)

REM ========================================
REM Step 4: Get Tomcat Path
REM ========================================
echo.
echo [STEP 4/7] Configuring Tomcat...
echo.

if "%CATALINA_HOME%"=="" (
    echo Tomcat path not set in CATALINA_HOME
    echo.
    set /p CATALINA_HOME="Enter Tomcat installation path (e.g., C:\apache-tomcat-10.1.20): "
    if "!CATALINA_HOME!"=="" (
        echo [ERROR] Tomcat path required
        pause
        exit /b 1
    )
)

REM Verify Tomcat exists
if not exist "!CATALINA_HOME!\bin\startup.bat" (
    echo [ERROR] Tomcat not found at: !CATALINA_HOME!
    echo Please check the path
    pause
    exit /b 1
)
echo [OK] Tomcat found at: !CATALINA_HOME!

REM ========================================
REM Step 5: Copy MySQL Connector to Tomcat
REM ========================================
echo.
echo [STEP 5/7] Setting up MySQL connector...
echo.

if not exist "!CATALINA_HOME!\lib\mysql-connector-j-8.0.33.jar" (
    echo Downloading MySQL connector...
    powershell -Command "Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar' -OutFile '!CATALINA_HOME!\lib\mysql-connector-j-8.0.33.jar' -ErrorAction SilentlyContinue"
    if exist "!CATALINA_HOME!\lib\mysql-connector-j-8.0.33.jar" (
        echo [OK] MySQL connector downloaded
    ) else (
        echo [WARNING] Could not download connector automatically
        echo Please manually copy mysql-connector-j-8.0.33.jar to !CATALINA_HOME!\lib\
    )
) else (
    echo [OK] MySQL connector already exists
)

REM ========================================
REM Step 6: Build WAR File
REM ========================================
echo.
echo [STEP 6/7] Building WAR file...
echo.

if exist "mvnw.cmd" (
    echo Using Maven wrapper...
    call mvnw.cmd clean package -Ptomcat -DskipTests
) else (
    echo Maven wrapper not found, trying system Maven...
    mvn clean package -Ptomcat -DskipTests
)

if not exist "target\yumcart-1.0.0.war" (
    echo [ERROR] WAR file not created!
    echo Build failed. Please check errors above.
    pause
    exit /b 1
)
echo [OK] WAR file built successfully: target\yumcart-1.0.0.war

REM ========================================
REM Step 7: Deploy to Tomcat
REM ========================================
echo.
echo [STEP 7/7] Deploying to Tomcat...
echo.

REM Stop Tomcat if running
echo Stopping Tomcat (if running)...
call "!CATALINA_HOME!\bin\shutdown.bat" 2>nul
timeout /t 3 /nobreak >nul

REM Remove old deployment
if exist "!CATALINA_HOME!\webapps\yumcart" (
    echo Removing old deployment...
    rmdir /s /q "!CATALINA_HOME!\webapps\yumcart"
)
if exist "!CATALINA_HOME!\webapps\yumcart.war" (
    del /f "!CATALINA_HOME!\webapps\yumcart.war"
)

REM Copy new WAR
echo Copying WAR to Tomcat...
copy /Y "target\yumcart-1.0.0.war" "!CATALINA_HOME!\webapps\yumcart.war"
if errorlevel 1 (
    echo [ERROR] Failed to copy WAR file!
    pause
    exit /b 1
)
echo [OK] WAR deployed

REM Start Tomcat
echo.
echo Starting Tomcat...
call "!CATALINA_HOME!\bin\startup.bat"

echo.
echo ========================================
echo   Deployment Complete!
echo ========================================
echo.
echo Application URL: http://localhost:8080/yumcart
echo.
echo Login credentials:
echo   Customer: customer / customer123
echo   Admin: admin / admin123
echo   Owner: owner / owner123
echo.
echo Waiting for Tomcat to start (30 seconds)...
timeout /t 30 /nobreak >nul

echo.
echo Opening browser...
start http://localhost:8080/yumcart

echo.
echo ========================================
echo   Application is running!
echo ========================================
echo.
echo To stop Tomcat, run:
echo   !CATALINA_HOME!\bin\shutdown.bat
echo.
pause
