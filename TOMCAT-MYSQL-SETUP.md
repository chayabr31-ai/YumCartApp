# YumCart - Tomcat + MySQL Setup Guide

## Quick Start

**Just run:** `RUN-TOMCAT-MYSQL.bat`

This script does everything automatically!

## What It Does

1. ✅ Checks Java installation
2. ✅ Finds MySQL installation
3. ✅ Creates database `yumcartdb`
4. ✅ Configures MySQL connection (password: Mysql@123)
5. ✅ Downloads MySQL connector to Tomcat
6. ✅ Builds WAR file
7. ✅ Deploys to Tomcat
8. ✅ Starts Tomcat
9. ✅ Opens browser

## Manual Setup (if needed)

### 1. MySQL Setup

```sql
CREATE DATABASE yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Password is configured as: `Mysql@123`

### 2. Tomcat Setup

1. Download Tomcat 10.x from https://tomcat.apache.org/
2. Extract to a folder (e.g., `C:\apache-tomcat-10.1.20`)
3. Set `CATALINA_HOME` environment variable OR enter path when script asks

### 3. MySQL Connector

The script downloads it automatically, or manually:
- Download: https://repo1.maven.org/maven2/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar
- Copy to: `%CATALINA_HOME%\lib\`

### 4. Build and Deploy

```cmd
mvnw.cmd clean package -Ptomcat
copy target\yumcart-1.0.0.war %CATALINA_HOME%\webapps\yumcart.war
%CATALINA_HOME%\bin\startup.bat
```

## Configuration Files

- **MySQL Connection**: `src/main/resources/application.properties`
- **Tomcat Context**: `src/main/webapp/META-INF/context.xml`
- **Web Config**: `src/main/webapp/WEB-INF/web.xml`

## Access Application

After deployment:
- **URL**: http://localhost:8080/yumcart
- **Login**: customer / customer123

## Stop Tomcat

```cmd
%CATALINA_HOME%\bin\shutdown.bat
```

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Port 8080 in use | Stop other services or change Tomcat port in `server.xml` |
| Database connection failed | Check MySQL is running: `net start MySQL80` |
| 404 Error | Ensure WAR is named `yumcart.war` in webapps folder |
| ClassNotFoundException | Ensure MySQL connector is in `%CATALINA_HOME%\lib\` |
