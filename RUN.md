# Run YumCart with MySQL and Tomcat

## 1. Start MySQL

Make sure MySQL 8 is running on `localhost:3306`.

- **Windows**: Start the MySQL service (e.g. `net start MySQL80` in an elevated Command Prompt).
- Or start MySQL from Services / MySQL Workbench / XAMPP etc.

## 2. Create the database

In a terminal (Command Prompt or PowerShell), run:

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

Enter your MySQL root password when asked.

Or run the script:

```bash
mysql -u root -p < database-setup.sql
```

## 3. Set MySQL password in the app

Edit `src/main/resources/application.properties` and set your MySQL password:

```properties
spring.datasource.username=root
spring.datasource.password=YOUR_MYSQL_PASSWORD
```

(Default in the project is `root`; change it if your MySQL root password is different.)

Optional: override without editing the file:

```bash
set SPRING_DATASOURCE_PASSWORD=yourpassword
mvn spring-boot:run
```

## 4. Run the application

### Option A: Run with embedded Tomcat (recommended for development)

From the project root `YumCartProject`:

**Command Prompt (cmd):**
```cmd
cd c:\Users\ADMIN\YumCartProject
mvn spring-boot:run
```

**PowerShell:** (use `;` not `&&`)
```powershell
cd c:\Users\ADMIN\YumCartProject; mvn spring-boot:run
```

Or double-click `run.bat` (runs in cmd).

Then open: **http://localhost:8080**

### Option B: Run on external Tomcat

1. Build the WAR (Tomcat provided by the server):

   ```bash
   mvn clean package -Ptomcat
   ```

2. Copy the WAR to Tomcat:

   ```bash
   copy target\yumcart-1.0.0.war %CATALINA_HOME%\webapps\
   ```

3. Start Tomcat (`%CATALINA_HOME%\bin\startup.bat` on Windows).

4. Open: **http://localhost:8080/yumcart**

## 5. Login (after first run)

The app seeds sample data on first run. Use:

- **Customer**: `customer` / `customer123`
- **Admin**: `admin` / `admin123`
- **Restaurant owner**: `owner` / `owner123`

## Troubleshooting

| Problem | What to do |
|--------|-------------|
| "Access denied for user 'root'@'localhost'" | Set the correct password in `application.properties` or `SPRING_DATASOURCE_PASSWORD`. |
| "Unknown database 'yumcartdb'" | Create the database (step 2). |
| Port 8080 already in use | Stop the other app using 8080 or set `server.port=8081` in `application.properties`. |
| Tomcat 404 for /yumcart | Ensure the WAR is deployed and context path is `/yumcart` (WAR name `yumcart.war`). |
