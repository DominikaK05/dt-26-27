CREATE DATABASE northwind;
USE northwind;

CREATE TABLE dim_date (
    dateID INT PRIMARY KEY,
    full_date DATE,
    day INT,
    month INT,
    month_name VARCHAR(15),
    quarter INT,
    year INT
);

CREATE TABLE dim_customer (
    customerID INT PRIMARY KEY,
    customer_name VARCHAR(50),
    contact_name VARCHAR(50),
    address VARCHAR(45),
    city VARCHAR(25),
    postal_code VARCHAR(10),
    country VARCHAR(25)
);

CREATE TABLE dim_employee (
    employeeID INT PRIMARY KEY,
    first_name VARCHAR(25),
    last_name VARCHAR(55),
    birth_date DATE
);

CREATE TABLE dim_shipper (
    shipperID INT PRIMARY KEY,
    shipper_name VARCHAR(25),
    phone VARCHAR(15)
);

CREATE TABLE dim_product (
    productID INT PRIMARY KEY,
    product_name VARCHAR(50),
    category_name VARCHAR(25),
    category_description VARCHAR(255),
    supplier_name VARCHAR(50),
    contact_name VARCHAR(50),
    supplier_address VARCHAR(45),
    supplier_city VARCHAR(20),
    supplier_postal_code VARCHAR(10),
    supplier_country VARCHAR(40),
    supplier_phone VARCHAR(15),
    unit VARCHAR(25),
    price DECIMAL(10,0)
);

CREATE TABLE fact_sales (
    salesID INT PRIMARY KEY,
    customerID INT,
    dateID INT,
    productID INT,
    employeeID INT,
    shipperID INT,
    quantity INT,
    revenue DECIMAL(12,2),
    FOREIGN KEY (customerID) REFERENCES dim_customer(customerID),
    FOREIGN KEY (dateID) REFERENCES dim_date(dateID),
    FOREIGN KEY (productID) REFERENCES dim_product(productID),
    FOREIGN KEY (employeeID) REFERENCES dim_employee(employeeID),
    FOREIGN KEY (shipperID) REFERENCES dim_shipper(shipperID)
);