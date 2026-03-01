# YumCart - Tomcat Deployment Guide

This guide explains how to deploy YumCart application to Apache Tomcat with MySQL database.

## Prerequisites

1. **Java JDK 17+** installed
2. **Apache Tomcat 10.x** (or Tomcat 9.x with Jakarta EE support)
3. **MySQL 8.0+** installed and running
4. **Maven 3.6+** installed

## Step 1: Database Setup

1. Start MySQL server:
```bash
# Windows
net start MySQL80

# Linux/Mac
sudo systemctl start mysql
```

2. Create database:
```bash
mysql -u root -p < database-setup.sql
```

Or manually:
```sql
CREATE DATABASE yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

3. Update database credentials in `src/main/resources/application.properties`:
```properties
spring.datasource.username=root
spring.datasource.password=your_password
```

## Step 2: Build WAR File

1. Navigate to project directory:
```bash
cd YumCartProject
```

2. Build the project for external Tomcat (use `-Ptomcat` so Tomcat is not bundled):
```bash
mvn clean package -Ptomcat
```

3. The WAR file will be created at: `target/yumcart-1.0.0.war`

To run with embedded Tomcat (e.g. `mvn spring-boot:run`), build without the profile:
```bash
mvn clean package
```

## Step 3: Deploy to Tomcat

### Option A: Copy WAR to Tomcat webapps directory

1. Stop Tomcat (if running):
```bash
# Windows
%CATALINA_HOME%\bin\shutdown.bat

# Linux/Mac
$CATALINA_HOME/bin/shutdown.sh
```

2. Copy WAR file:
```bash
# Windows
copy target\yumcart-1.0.0.war %CATALINA_HOME%\webapps\yumcart.war

# Linux/Mac
cp target/yumcart-1.0.0.war $CATALINA_HOME/webapps/yumcart.war
```

3. Start Tomcat:
```bash
# Windows
%CATALINA_HOME%\bin\startup.bat

# Linux/Mac
$CATALINA_HOME/bin/startup.sh
```

### Option B: Use Tomcat Manager (Recommended)

1. Access Tomcat Manager: http://localhost:8080/manager/html
2. Login with admin credentials
3. Upload WAR file through the web interface
4. Deploy the application

### Option C: Manual Deployment

1. Create directory in webapps:
```bash
mkdir %CATALINA_HOME%\webapps\yumcart
```

2. Extract WAR contents:
```bash
# Windows
jar xf target\yumcart-1.0.0.war -C %CATALINA_HOME%\webapps\yumcart

# Linux/Mac
unzip target/yumcart-1.0.0.war -d $CATALINA_HOME/webapps/yumcart
```

3. Restart Tomcat

## Step 4: Configure Tomcat (Optional)

### Set JAVA_OPTS for better performance:

Edit `%CATALINA_HOME%\bin\setenv.bat` (Windows) or `$CATALINA_HOME/bin/setenv.sh` (Linux/Mac):

```bash
# Windows
set JAVA_OPTS=-Xms512m -Xmx1024m -XX:PermSize=256m -XX:MaxPermSize=512m

# Linux/Mac
export JAVA_OPTS="-Xms512m -Xmx1024m -XX:PermSize=256m -XX:MaxPermSize=512m"
```

### Configure MySQL JDBC Driver

1. Download MySQL Connector/J: https://dev.mysql.com/downloads/connector/j/
2. Copy `mysql-connector-j-8.x.x.jar` to `%CATALINA_HOME%\lib\`

## Step 5: Access Application

1. Application URL: http://localhost:8080/yumcart
2. Or if deployed as ROOT: http://localhost:8080

## Step 6: Verify Deployment

1. Check Tomcat logs: `%CATALINA_HOME%\logs\catalina.out`
2. Check application logs: `%CATALINA_HOME%\logs\yumcart.log`
3. Verify database connection in logs

## Troubleshooting

### Issue: ClassNotFoundException for MySQL Driver
**Solution**: Copy MySQL connector JAR to Tomcat lib directory

### Issue: Database connection failed
**Solution**: 
- Verify MySQL is running
- Check credentials in application.properties
- Ensure database exists

### Issue: 404 Error
**Solution**: 
- Check WAR deployment path
- Verify context path matches URL
- Check Tomcat logs for errors

### Issue: Port already in use
**Solution**: 
- Change Tomcat port in `server.xml`
- Or stop other applications using port 8080

## Production Recommendations

1. **Security**:
   - Change default database passwords
   - Enable HTTPS in Tomcat
   - Configure firewall rules
   - Use connection pooling

2. **Performance**:
   - Enable JPA second-level cache
   - Configure connection pool size
   - Enable Thymeleaf template caching

3. **Monitoring**:
   - Set up application monitoring
   - Configure log rotation
   - Monitor database performance

## Environment Variables

You can override database settings using environment variables:

```bash
export SPRING_DATASOURCE_URL=jdbc:mysql://localhost:3306/yumcartdb
export SPRING_DATASOURCE_USERNAME=root
export SPRING_DATASOURCE_PASSWORD=yourpassword
```

## Additional Resources

- [Apache Tomcat Documentation](https://tomcat.apache.org/tomcat-10.0-doc/)
- [Spring Boot WAR Deployment](https://docs.spring.io/spring-boot/docs/current/reference/html/deployment.html#deployment.installing.application-servers.war-files)
- [MySQL Documentation](https://dev.mysql.com/doc/)
