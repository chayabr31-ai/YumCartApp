@echo off
REM YumCart - Run with MySQL and embedded Tomcat
REM 1. Ensure MySQL is running and database yumcartdb exists (see RUN.md)
REM 2. Set your MySQL password in application.properties or set SPRING_DATASOURCE_PASSWORD below

cd /d "%~dp0"

REM Optional: set MySQL password here instead of editing application.properties
REM set SPRING_DATASOURCE_PASSWORD=root

echo Starting YumCart (MySQL + Tomcat)...
echo Open http://localhost:8080 when ready.
echo.
call mvn spring-boot:run

pause
