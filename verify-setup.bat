@echo off
REM Verify all components are ready

echo ========================================
echo YumCart - Setup Verification
echo ========================================
echo.

set ERRORS=0

echo Checking files...
if not exist "pom.xml" (
    echo [ERROR] pom.xml not found
    set /a ERRORS+=1
) else (
    echo [OK] pom.xml exists
)

if not exist "src\main\java\com\yumcart\YumCartApplication.java" (
    echo [ERROR] Main application class not found
    set /a ERRORS+=1
) else (
    echo [OK] Application class exists
)

if not exist "src\main\resources\application.properties" (
    echo [ERROR] application.properties not found
    set /a ERRORS+=1
) else (
    echo [OK] application.properties exists
    findstr /C:"Mysql@123" "src\main\resources\application.properties" >nul
    if errorlevel 1 (
        echo [WARNING] MySQL password not set to Mysql@123
    ) else (
        echo [OK] MySQL password configured
    )
)

if not exist "mvnw.cmd" (
    echo [WARNING] Maven wrapper not found
    echo Will download on first run
) else (
    echo [OK] Maven wrapper exists
)

echo.
echo Checking prerequisites...
where java >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Java not found in PATH
    set /a ERRORS+=1
) else (
    echo [OK] Java found
    java -version 2>&1 | findstr /i "version"
)

mysql --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] MySQL command not in PATH
    echo Ensure MySQL is installed and running
) else (
    echo [OK] MySQL command found
    mysql --version
)

echo.
echo ========================================
if %ERRORS%==0 (
    echo [SUCCESS] All checks passed!
    echo.
    echo Ready to run: Double-click COMPLETE-SETUP.bat
) else (
    echo [ERROR] Found %ERRORS% error(s)
    echo Please fix the issues above
)
echo ========================================
echo.
pause
