useto@echo off
REM Deploy YumCart WAR to Tomcat
REM Uses CATALINA_HOME environment variable or prompts for path

if "%CATALINA_HOME%"=="" (
    set CATALINA_HOME=C:\apache-tomcat-10.1.20
)
set WAR_FILE=target\yumcart-1.0.0.war

echo ========================================
echo YumCart - Tomcat Deployment
echo ========================================
echo.

REM Check if WAR exists
if not exist "%WAR_FILE%" (
    echo ERROR: WAR file not found: %WAR_FILE%
    echo.
    echo Please build the WAR file first using your IDE:
    echo   - IntelliJ: Maven tool window -^> Lifecycle -^> package
    echo   - Eclipse: Right-click project -^> Run As -^> Maven build (clean package -Ptomcat)
    echo.
    pause
    exit /b 1
)

REM Check if Tomcat exists
if not exist "%CATALINA_HOME%\bin\startup.bat" (
    echo ERROR: Tomcat not found at: %CATALINA_HOME%
    echo.
    echo Please update CATALINA_HOME in this script to your Tomcat path.
    echo.
    pause
    exit /b 1
)

echo Stopping Tomcat (if running)...
call "%CATALINA_HOME%\bin\shutdown.bat" 2>nul
timeout /t 3 /nobreak >nul

echo Copying WAR to Tomcat webapps...
copy /Y "%WAR_FILE%" "%CATALINA_HOME%\webapps\yumcart.war"
if errorlevel 1 (
    echo ERROR: Failed to copy WAR file.
    pause
    exit /b 1
)

echo Starting Tomcat...
call "%CATALINA_HOME%\bin\startup.bat"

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
