@echo off
REM ========================================
REM YumCart - MySQL Database Setup
REM ========================================

setlocal enabledelayedexpansion

echo.
echo ========================================
echo   YumCart - MySQL Database Setup
echo ========================================
echo.

set MYSQL_USER=root
set MYSQL_PASSWORD=Mysql@123

echo Checking MySQL connection...
mysql -u %MYSQL_USER% -p%MYSQL_PASSWORD% -e "SELECT 1;" >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Cannot connect to MySQL
    echo.
    echo Please ensure:
    echo   1. MySQL service is running
    echo   2. Password is correct: %MYSQL_PASSWORD%
    echo   3. MySQL is accessible
    echo.
    pause
    exit /b 1
)

echo [OK] MySQL connection successful
echo.

echo Creating database 'yumcartdb'...
mysql -u %MYSQL_USER% -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
if errorlevel 1 (
    echo [ERROR] Failed to create database
    pause
    exit /b 1
)

echo [OK] Database created successfully
echo.

echo Verifying database...
mysql -u %MYSQL_USER% -p%MYSQL_PASSWORD% -e "SHOW DATABASES LIKE 'yumcartdb';"
echo.

echo ========================================
echo   MySQL Setup Complete!
echo ========================================
echo.
echo Database: yumcartdb
echo User: %MYSQL_USER%
echo Password: %MYSQL_PASSWORD%
echo.
echo Tables will be created automatically when
echo the application starts (Hibernate ddl-auto=update)
echo.
pause
