-- YumCart Database Setup Script for MySQL
-- Run this script to create the database and set up initial configuration

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS yumcartdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE yumcartdb;

-- Note: Tables will be created automatically by Hibernate/JPA
-- with ddl-auto=update setting in application.properties

-- Optional: Create a dedicated user for the application
-- CREATE USER IF NOT EXISTS 'yumcart_user'@'localhost' IDENTIFIED BY 'yumcart_password';
-- GRANT ALL PRIVILEGES ON yumcartdb.* TO 'yumcart_user'@'localhost';
-- FLUSH PRIVILEGES;

-- Verify database creation
SHOW DATABASES LIKE 'yumcartdb';
