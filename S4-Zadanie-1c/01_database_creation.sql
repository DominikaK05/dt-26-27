-- 01_database_creation.sql

CREATE DATABASE retail;

CREATE TABLE retail_sales (
    invoice_no VARCHAR(20),
    stock_code VARCHAR(50),
    description TEXT,
    quantity INT,
    invoice_date TIMESTAMP, -- DATETIME NO V PostgreSQL takto to bere
    unit_price DECIMAL(10, 2),
    customer_id INT,
    country VARCHAR(100)
)