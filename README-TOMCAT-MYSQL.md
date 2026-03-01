# YumCart - Run on Tomcat with MySQL

## Quick Start

### Option 1: All-in-One Script (Recommended)
**Double-click:** `RUN-TOMCAT-MYSQL.bat`

This script will:
- ✅ Check Java and MySQL
- ✅ Create MySQL database automatically
- ✅ Build WAR file
- ✅ Deploy to Tomcat
- ✅ Start Tomcat
- ✅ Open browser

---

### Option 2: Step-by-Step

#### Step 1: Setup MySQL Database
**Double-click:** `SETUP-MYSQL.bat`

Or manually:
```cmd
mysql -u root -pMysql@123 -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

#### Step 2: Build WAR File
**Double-click:** `BUILD-WAR.bat`

Or manually:
```cmd
mvnw.cmd clean package -Ptomcat
```

#### Step 3: Deploy to Tomcat

**Option A: Use script**
1. Set `CATALINA_HOME` environment variable to your Tomcat path
2. Copy `target\yumcart-1.0.0.war` to `%CATALINA_HOME%\webapps\yumcart.war`
3. **Double-click:** `START-TOMCAT.bat`

**Option B: Manual**
```cmd
copy target\yumcart-1.0.0.war %CATALINA_HOME%\webapps\yumcart.war
%CATALINA_HOME%\bin\startup.bat
```

#### Step 4: Access Application
Open: **http://localhost:8080/yumcart**

---

## Configuration

### MySQL Settings
- **Host:** localhost:3306
- **Database:** yumcartdb
- **User:** root
- **Password:** Mysql@123

Configured in: `src/main/resources/application.properties`

### Tomcat Settings
- **Port:** 8080 (default)
- **Context Path:** /yumcart (from WAR name)
- **WAR File:** yumcart-1.0.0.war

---

## Scripts Available

| Script | Purpose |
|--------|---------|
| `RUN-TOMCAT-MYSQL.bat` | Complete setup and run (all-in-one) |
| `SETUP-MYSQL.bat` | Create MySQL database |
| `BUILD-WAR.bat` | Build WAR file for Tomcat |
| `START-TOMCAT.bat` | Start Tomcat server |
| `STOP-TOMCAT.bat` | Stop Tomcat server |

---

## Login Credentials

After first run, sample data is loaded:

- **Customer:** `customer` / `customer123`
- **Admin:** `admin` / `admin123`
- **Restaurant Owner:** `owner` / `owner123`

---

## Troubleshooting

### MySQL Connection Failed
- Check MySQL service is running: `net start MySQL80`
- Verify password: `Mysql@123`
- Test connection: `mysql -u root -pMysql@123`

### Tomcat Won't Start
- Check `CATALINA_HOME` is set correctly
- Check port 8080 is not in use
- Check Tomcat logs: `%CATALINA_HOME%\logs\catalina.out`

### 404 Error
- Ensure WAR is named `yumcart.war` in webapps folder
- Check Tomcat started successfully
- Verify context path: http://localhost:8080/yumcart

### Build Failed
- Ensure Java JDK 17+ is installed
- Check internet connection (first build downloads dependencies)
- Verify `mvnw.cmd` exists in project root

---

## Manual Commands

### Create Database
```cmd
mysql -u root -pMysql@123 -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

### Build WAR
```cmd
mvnw.cmd clean package -Ptomcat
```

### Deploy WAR
```cmd
copy target\yumcart-1.0.0.war %CATALINA_HOME%\webapps\yumcart.war
```

### Start Tomcat
```cmd
%CATALINA_HOME%\bin\startup.bat
```

### Stop Tomcat
```cmd
%CATALINA_HOME%\bin\shutdown.bat
```

---

## Environment Variables

Set these for easier use:

```cmd
set CATALINA_HOME=C:\apache-tomcat-10.1.20
set JAVA_HOME=C:\Program Files\Java\jdk-17
```

Add to System Environment Variables for permanent setup.
