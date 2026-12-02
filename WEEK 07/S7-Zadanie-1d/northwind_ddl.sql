CREATE DATABASE northwind_1d;
USE northwind_1d;

CREATE TABLE sdim_days (
    dayID INT PRIMARY KEY,
    day_name VARCHAR(15)
);

CREATE TABLE sdim_months (
    monthID INT PRIMARY KEY,
    month_name VARCHAR(15)
);

CREATE TABLE sdim_hours (
    hoursID INT PRIMARY KEY,
    hour INT,
    hour_12 INT
);

CREATE TABLE sdim_minutes (
    minuteID INT PRIMARY KEY,
    minute INT,
    seconds INT
);

CREATE TABLE dim_date (
    dateID INT PRIMARY KEY,
    year VARCHAR(4),
    dayID INT,
    monthID INT,
    hoursID INT,
    minuteID INT,
    FOREIGN KEY (dayID) REFERENCES sdim_days(dayID),
    FOREIGN KEY (monthID) REFERENCES sdim_months(monthID),
    FOREIGN KEY (hoursID) REFERENCES sdim_hours(hoursID),
    FOREIGN KEY (minuteID) REFERENCES sdim_minutes(minuteID)
);

CREATE TABLE sdim_country (
    countryID INT PRIMARY KEY,
    country_name VARCHAR(45)
);

CREATE TABLE sdim_city (
    cityID INT PRIMARY KEY,
    city_name VARCHAR(45)
);

CREATE TABLE sdim_address (
    adressID INT PRIMARY KEY,
    adress VARCHAR(45),
    PostalCode INT
);

CREATE TABLE dim_customers (
    customerID INT PRIMARY KEY,
    customer_name VARCHAR(45),
    customer_surname VARCHAR(45),
    adressID INT,
    cityID INT,
    countryID INT,
    FOREIGN KEY (adressID) REFERENCES sdim_address(adressID),
    FOREIGN KEY (cityID) REFERENCES sdim_city(cityID),
    FOREIGN KEY (countryID) REFERENCES sdim_country(countryID)
);

CREATE TABLE dim_employees (
    employeesID INT PRIMARY KEY,
    employee_name VARCHAR(45),
    employee_surname VARCHAR(45),
    adressID INT,
    cityID INT,
    countryID INT,
    FOREIGN KEY (adressID) REFERENCES sdim_address(adressID),
    FOREIGN KEY (cityID) REFERENCES sdim_city(cityID),
    FOREIGN KEY (countryID) REFERENCES sdim_country(countryID)
);

CREATE TABLE sdim_categories (
    categoryID INT PRIMARY KEY,
    category_name VARCHAR(25),
    description VARCHAR(255)
);

CREATE TABLE bridge_suppliers (
    supplierID INT PRIMARY KEY,
    supplierName VARCHAR(50),
    contactName VARCHAR(50),
    phone VARCHAR(15),
    adressID INT,
    cityID INT,
    countryID INT,
    FOREIGN KEY (adressID) REFERENCES sdim_address(adressID),
    FOREIGN KEY (cityID) REFERENCES sdim_city(cityID),
    FOREIGN KEY (countryID) REFERENCES sdim_country(countryID)
);

CREATE TABLE dim_products (
    productID INT PRIMARY KEY,
    product_name VARCHAR(50),
    unit VARCHAR(25),
    price DECIMAL(10,0),
    categoryID INT,
    supplierID INT,
    FOREIGN KEY (categoryID) REFERENCES sdim_categories(categoryID),
    FOREIGN KEY (supplierID) REFERENCES bridge_suppliers(supplierID)
);

CREATE TABLE fact_orders (
    orderID INT PRIMARY KEY,
    quantity INT,
    dateID INT,
    customerID INT,
    employeesID INT,
    productID INT,
    FOREIGN KEY (dateID) REFERENCES dim_date(dateID),
    FOREIGN KEY (customerID) REFERENCES dim_customers(customerID),
    FOREIGN KEY (employeesID) REFERENCES dim_employees(employeesID),
    FOREIGN KEY (productID) REFERENCES dim_products(productID)
);