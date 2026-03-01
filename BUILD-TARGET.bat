@echo off
REM ========================================
REM YumCart - Build Target Directory and WAR
REM Creates target folder and builds WAR file
REM ========================================

setlocal enabledelayedexpansion
color 0A

echo.
echo ========================================
echo   YumCart - Building Target Directory
echo ========================================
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
echo.

REM Create target directory structure
echo [STEP 1/3] Creating target directory structure...
if not exist "target" mkdir target
if not exist "target\classes" mkdir target\classes
if not exist "target\maven-archiver" mkdir target\maven-archiver
if not exist "target\maven-status" mkdir target\maven-status
echo [OK] Target directories created
echo.

REM Check MySQL database exists
echo [STEP 2/3] Verifying MySQL database...
set MYSQL_PASSWORD=Mysql@123
mysql -u root -p%MYSQL_PASSWORD% -e "USE yumcartdb;" 2>nul
if errorlevel 1 (
    echo Creating database...
    mysql -u root -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul
    if errorlevel 1 (
        echo [WARNING] Could not create database automatically
        echo Please ensure MySQL is running
    ) else (
        echo [OK] Database created
    )
) else (
    echo [OK] Database exists
)
echo.

REM Build WAR file
echo [STEP 3/3] Building WAR file...
echo.
echo This will:
echo   - Download dependencies (first time only)
echo   - Compile Java classes
echo   - Package into WAR file
echo   - Create target directory with all files
echo.

if exist "mvnw.cmd" (
    echo Using Maven wrapper...
    call mvnw.cmd clean package -Ptomcat -DskipTests
) else (
    echo Maven wrapper not found, trying system Maven...
    mvn clean package -Ptomcat -DskipTests
)

if exist "target\yumcart-1.0.0.war" (
    echo.
    echo ========================================
    echo   Build Successful!
    echo ========================================
    echo.
    echo WAR file created: target\yumcart-1.0.0.war
    echo.
    dir target\yumcart-1.0.0.war
    echo.
    echo Next steps:
    echo   1. Deploy WAR to Tomcat
    echo   2. Or run: RUN-TOMCAT-MYSQL.bat
    echo.
) else (
    echo.
    echo [ERROR] WAR file not created!
    echo Check errors above.
    echo.
    pause
    exit /b 1
)

pause
