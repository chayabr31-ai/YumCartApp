# Deploy YumCart to Tomcat (Without Maven Command Line)

## Prerequisites

- **Java JDK 17+** installed
- **Apache Tomcat 10.x** installed
- **MySQL 8.0+** running
- **IDE** (IntelliJ IDEA, Eclipse, or VS Code) - for building the WAR

## Step 1: Start MySQL and Create Database

1. Start MySQL service:
   ```cmd
   net start MySQL80
   ```

2. Create database:
   ```cmd
   mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
   ```

3. Update MySQL password in `src/main/resources/application.properties`:
   ```properties
   spring.datasource.password=YOUR_MYSQL_PASSWORD
   ```

## Step 2: Build WAR File Using IDE

### Option A: IntelliJ IDEA

1. **Open Project**: File → Open → Select `YumCartProject` folder
2. **Wait for Maven sync**: IntelliJ will automatically download dependencies
3. **Build WAR**:
   - Right-click on `pom.xml` → Maven → Reload Project
   - View → Tool Windows → Maven
   - Expand `yumcart` → Lifecycle → Double-click `package`
   - WAR file will be created at: `target/yumcart-1.0.0.war`

### Option B: Eclipse

1. **Import Project**: File → Import → Maven → Existing Maven Projects → Select `YumCartProject`
2. **Build WAR**:
   - Right-click project → Run As → Maven build...
   - Goals: `clean package -Ptomcat`
   - Click Run
   - WAR file: `target/yumcart-1.0.0.war`

### Option C: VS Code

1. **Open Folder**: File → Open Folder → Select `YumCartProject`
2. **Install Extensions**: Java Extension Pack, Maven for Java
3. **Build**: 
   - Open Command Palette (Ctrl+Shift+P)
   - Type "Maven: Execute Commands"
   - Select `clean package -Ptomcat`
   - WAR file: `target/yumcart-1.0.0.war`

## Step 3: Deploy to Tomcat

### Method 1: Copy WAR to webapps (Easiest)

1. **Stop Tomcat** (if running):
   ```cmd
   %CATALINA_HOME%\bin\shutdown.bat
   ```

2. **Copy WAR file**:
   ```cmd
   copy target\yumcart-1.0.0.war %CATALINA_HOME%\webapps\yumcart.war
   ```
   Or manually copy `yumcart-1.0.0.war` from `target` folder to Tomcat's `webapps` folder and rename it to `yumcart.war`

3. **Start Tomcat**:
   ```cmd
   %CATALINA_HOME%\bin\startup.bat
   ```

4. **Access**: http://localhost:8080/yumcart

### Method 2: Use Tomcat Manager (Recommended)

1. **Enable Manager**: Edit `%CATALINA_HOME%\conf\tomcat-users.xml`:
   ```xml
   <tomcat-users>
       <role rolename="manager-gui"/>
       <user username="admin" password="admin" roles="manager-gui"/>
   </tomcat-users>
   ```

2. **Start Tomcat**: `%CATALINA_HOME%\bin\startup.bat`

3. **Access Manager**: http://localhost:8080/manager/html
   - Login: admin / admin
   - Scroll to "WAR file to deploy"
   - Select `target/yumcart-1.0.0.war`
   - Click Deploy

4. **Access App**: http://localhost:8080/yumcart

## Step 4: Verify Deployment

1. **Check Tomcat logs**: `%CATALINA_HOME%\logs\catalina.out`
   - Look for: "Started YumCartApplication"
   - Look for: Database connection success

2. **Test the app**:
   - Open: http://localhost:8080/yumcart
   - Login: `customer` / `customer123`
   - Browse restaurants and add items to cart

## Troubleshooting

| Issue | Solution |
|-------|----------|
| 404 Error | Check WAR name is `yumcart.war` in webapps folder |
| Database connection failed | Verify MySQL is running and password in `application.properties` |
| Port 8080 in use | Change Tomcat port in `server.xml` or stop other services |
| ClassNotFoundException | Ensure MySQL connector JAR is in `%CATALINA_HOME%\lib\` |

## Quick Deploy Script

The `deploy-to-tomcat.bat` script automates deployment. Update `CATALINA_HOME` in the script to your Tomcat path.
