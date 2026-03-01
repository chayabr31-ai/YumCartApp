# 🎯 START HERE - YumCart Quick Start

## ✅ What You Need

1. **Java JDK 17+** (check: `java -version`)
2. **MySQL 8.0+** running (check: `mysql --version`)
3. **Tomcat 10.x** (only if using external Tomcat)

## 🚀 Run the Application

### Easiest Way: Embedded Tomcat

**Double-click:** `setup-and-run.bat`

That's it! The script does everything:
- Creates database
- Builds the app
- Starts server
- Opens browser

**Access:** http://localhost:8080

**Login:** `customer` / `customer123`

---

### Deploy to External Tomcat

**Double-click:** `build-and-deploy.bat`

The script will:
- Build WAR file
- Deploy to Tomcat
- Start Tomcat
- Open browser

**Access:** http://localhost:8080/yumcart

---

## 📝 First Time Setup

When you run the scripts, you'll be asked for:
- **MySQL root password** (enter your MySQL password)

That's all! The scripts handle everything else.

---

## 🐛 Troubleshooting

**"Java not found"**
- Install JDK 17+ from https://adoptium.net/
- Add Java to PATH

**"MySQL connection failed"**
- Make sure MySQL is running: `net start MySQL80`
- Check password is correct

**"Port 8080 in use"**
- Stop other applications using port 8080
- Or change port in `application.properties`: `server.port=8081`

---

## 📚 More Help

- **Detailed deployment:** See `TOMCAT-DEPLOY.md`
- **Full documentation:** See `README.md`
- **Database setup:** See `database-setup.sql`
