@echo off
REM ========================================
REM YumCart - Start Tomcat Server
REM ========================================

setlocal enabledelayedexpansion

if "%CATALINA_HOME%"=="" (
    echo CATALINA_HOME not set
    set /p CATALINA_HOME="Enter Tomcat path: "
    if "!CATALINA_HOME!"=="" (
        echo ERROR: Tomcat path required
        pause
        exit /b 1
    )
)

if not exist "!CATALINA_HOME!\bin\startup.bat" (
    echo ERROR: Tomcat not found at: !CATALINA_HOME!
    pause
    exit /b 1
)

echo Starting Tomcat...
call "!CATALINA_HOME!\bin\startup.bat"

echo.
echo Tomcat started!
echo Application: http://localhost:8080/yumcart
echo Logs: !CATALINA_HOME!\logs\catalina.out
echo.
pause
