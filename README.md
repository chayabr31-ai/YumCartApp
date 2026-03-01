<<<<<<< HEAD
# YumCart - Food Delivery Web Application

A full-stack food delivery web application built with Java Spring Boot, designed to run on Apache Tomcat with MySQL database.

## 🚀 ONE-CLICK START

**Just double-click:** `COMPLETE-SETUP.bat`

That's it! The script does everything automatically.

## Features

- **User Management**: User registration, login, and authentication
- **Restaurant Management**: Browse restaurants, view menus
- **Shopping Cart**: Add items to cart, update quantities, remove items
- **Order Management**: Place orders, track order status, cancel orders
- **Security**: Spring Security integration with role-based access control
- **Database**: MySQL with JPA/Hibernate

## Technology Stack

- **Backend**: Java 17, Spring Boot 3.2.0
- **Server**: Apache Tomcat 10.x
- **Security**: Spring Security
- **Database**: MySQL 8.0+
- **ORM**: Spring Data JPA / Hibernate
- **Frontend**: Thymeleaf templates, Bootstrap 5
- **Build Tool**: Maven

## 🚀 Quick Start - Fully Automated

### Option 1: Run with Embedded Tomcat (Easiest)

**Just double-click:** `setup-and-run.bat`

This script will:
- ✅ Check Java installation
- ✅ Create MySQL database automatically
- ✅ Update MySQL password in config
- ✅ Download Maven (first time only - no installation needed!)
- ✅ Build and run the application
- ✅ Open http://localhost:8080 automatically

**Requirements:** Java JDK 17+ and MySQL running

---

### Option 2: Deploy to External Tomcat

**Just double-click:** `build-and-deploy.bat`

This script will:
- ✅ Check Java installation
- ✅ Create MySQL database
- ✅ Update MySQL password
- ✅ Build WAR file (using Maven wrapper - no Maven install needed!)
- ✅ Deploy to Tomcat automatically
- ✅ Start Tomcat
- ✅ Open http://localhost:8080/yumcart

**Requirements:** Java JDK 17+, MySQL running, and Tomcat installed

---

### Manual Steps (if scripts don't work)

1. **Start MySQL** and create database:
   ```cmd
   mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
   ```

2. **Build WAR** (no Maven installation needed - uses wrapper):
   ```cmd
   mvnw.cmd clean package -Ptomcat
   ```

3. **Deploy to Tomcat**:
   ```cmd
   copy target\yumcart-1.0.0.war %CATALINA_HOME%\webapps\yumcart.war
   %CATALINA_HOME%\bin\startup.bat
   ```

📖 **Detailed instructions**: See `TOMCAT-DEPLOY.md`

### Sample Data

On first run (with empty database), the application seeds:
- **Users**: admin/admin123, customer/customer123, owner/owner123
- **Restaurants**: Pizza Palace (Italian), Burger Hub (American) with menu items

## Configuration

### MySQL Database

The application is configured to use MySQL by default. Update `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/yumcartdb?createDatabaseIfNotExist=true&useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=yourpassword
```

### Tomcat Deployment

The application is packaged as a WAR file and extends `SpringBootServletInitializer` for Tomcat deployment. See `DEPLOYMENT.md` for detailed deployment instructions.

## Project Structure

```
src/
├── main/
│   ├── java/com/yumcart/
│   │   ├── config/          # Configuration classes
│   │   ├── controller/       # REST/Web controllers
│   │   ├── model/           # Entity models
│   │   ├── repository/      # JPA repositories
│   │   ├── service/         # Business logic services
│   │   └── YumCartApplication.java
│   ├── resources/
│   │   ├── static/          # CSS, JS, images
│   │   ├── templates/       # Thymeleaf templates
│   │   └── application.properties
│   └── webapp/
│       └── WEB-INF/         # Web deployment descriptors
└── pom.xml
```

## User Roles

- **CUSTOMER**: Default role for registered users
- **RESTAURANT_OWNER**: Can manage restaurants and menus
- **ADMIN**: Full system access

## API Endpoints

### Public Endpoints
- `GET /` - Home page
- `GET /home` - Home page with restaurants
- `GET /restaurants` - List all restaurants
- `GET /restaurants/{id}` - View restaurant details and menu
- `GET /login` - Login page
- `GET /register` - Registration page

### Authenticated Endpoints
- `GET /cart` - View shopping cart
- `POST /cart/add` - Add item to cart
- `POST /cart/update/{id}` - Update cart item quantity
- `POST /cart/remove/{id}` - Remove item from cart
- `GET /orders` - View user orders
- `GET /orders/{id}` - View order details
- `POST /orders/create` - Create order from cart
- `POST /orders/{id}/cancel` - Cancel order

## Database Schema

Tables are created automatically by Hibernate with `ddl-auto=update`:
- **users**: User accounts
- **restaurants**: Restaurant information
- **menu_items**: Menu items for restaurants
- **carts**: Shopping carts
- **cart_items**: Items in shopping carts
- **orders**: Orders placed by users
- **order_items**: Items in orders

## Development

### Running Locally (Embedded Server)

For development, you can still run with embedded server:

```bash
mvn spring-boot:run
```

### Running on Tomcat

1. Build WAR: `mvn clean package`
2. Deploy to Tomcat
3. Access at: http://localhost:8080/yumcart

## Troubleshooting

- **Database Connection Issues**: Verify MySQL is running and credentials are correct
- **Deployment Issues**: Check Tomcat logs in `$CATALINA_HOME/logs/`
- **Port Conflicts**: Change Tomcat port in `server.xml` or application port in `application.properties`

## Production Recommendations

1. Change default database passwords
2. Enable HTTPS in Tomcat
3. Configure connection pooling
4. Enable Thymeleaf template caching
5. Set up proper logging and monitoring

## License

This project is for educational purposes.

## Author

YumCart Development Team
=======
# YumCartApp
>>>>>>> c131794d1da2ab7e81678eaafa0ee0ff74016ba1
