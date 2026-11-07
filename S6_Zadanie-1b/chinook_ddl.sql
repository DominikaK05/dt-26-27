CREATE DATABASE chinook_star;
USE chinook_star;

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
    first_name VARCHAR(40),
    last_name VARCHAR(20),
    address VARCHAR(70),
    city VARCHAR(40),
    country VARCHAR(40),
    postal_code VARCHAR(15),
    phone VARCHAR(24),
    email VARCHAR(60)
);

CREATE TABLE dim_employees (
    employeeID INT PRIMARY KEY,
    first_name VARCHAR(20),
    last_name VARCHAR(20),
    address VARCHAR(70),
    city VARCHAR(40),
    postal_code VARCHAR(15),
    country VARCHAR(40),
    email VARCHAR(60)
);

CREATE TABLE dim_track (
    trackID INT PRIMARY KEY,
    track_name VARCHAR(200),
    artist_name VARCHAR(120),
    album_title VARCHAR(160),
    genre_name VARCHAR(120),
    media_type VARCHAR(120),
    composer VARCHAR(220),
    milliseconds INT,
    bytes INT
);

CREATE TABLE fact_sales (
    salesID INT PRIMARY KEY,
    customerID INT,
    dateID INT,
    trackID INT,
    employeeID INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    revenue DECIMAL(12,2),
    CONSTRAINT fk_sales_customer FOREIGN KEY (customerID) REFERENCES dim_customer(customerID),
    CONSTRAINT fk_sales_date FOREIGN KEY (dateID) REFERENCES dim_date(dateID),
    CONSTRAINT fk_sales_track FOREIGN KEY (trackID) REFERENCES dim_track(trackID),
    CONSTRAINT fk_sales_employee FOREIGN KEY (employeeID) REFERENCES dim_employees(employeeID)
);