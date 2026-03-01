@echo off
REM ========================================
REM YumCart - Quick Start (One-Click Run)
REM ========================================

echo.
echo Starting YumCart...
echo.

REM Set MySQL password
set MYSQL_PASSWORD=Mysql@123

REM Create database silently
mysql -u root -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul

REM Run the application
if exist "mvnw.cmd" (
    call mvnw.cmd spring-boot:run
) else (
    echo Maven wrapper not found. Running complete setup...
    call COMPLETE-SETUP.bat
)
