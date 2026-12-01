
CREATE DATABASE IF NOT EXISTS data_quality_monitor;

USE data_quality_monitor;

-- Raw source data table
CREATE TABLE IF NOT EXISTS raw_orders (
    record_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    customer_name VARCHAR(100),
    order_date DATE,
    order_amount DECIMAL(10,2),
    order_status VARCHAR(30)
);

-- Cleaned data table
CREATE TABLE IF NOT EXISTS cleaned_orders (
    record_id INT NOT NULL PRIMARY KEY,
    order_id INT,
    customer_name VARCHAR(100),
    order_date DATE,
    order_amount DECIMAL(10,2),
    order_status VARCHAR(30),
    quality_status VARCHAR(20)
);
