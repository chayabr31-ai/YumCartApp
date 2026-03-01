@echo off
REM YumCart - Build WAR and deploy to Tomcat
REM 1. Set CATALINA_HOME to your Tomcat folder (e.g. C:\Program Files\Apache Software Foundation\Tomcat 10.1)
REM 2. Ensure MySQL is running and yumcartdb exists
REM 3. Start Tomcat after this script copies the WAR

cd /d "%~dp0"

if "%CATALINA_HOME%"=="" (
    echo ERROR: CATALINA_HOME is not set.
    echo Example: set CATALINA_HOME=C:\apache-tomcat-10.1.20
    exit /b 1
)

echo Building WAR for external Tomcat...
call mvn clean package -Ptomcat -q
if errorlevel 1 (
    echo Build failed.
    exit /b 1
)

echo Copying WAR to Tomcat webapps...
copy /Y target\yumcart-1.0.0.war "%CATALINA_HOME%\webapps\yumcart.war"
echo.
echo Done. Start Tomcat: %CATALINA_HOME%\bin\startup.bat
echo Then open: http://localhost:8080/yumcart
pause
