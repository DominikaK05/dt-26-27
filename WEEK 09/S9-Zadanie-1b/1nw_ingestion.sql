-- Active: 1795004025368@@127.0.0.1@5432@northwind_elt
\set ON_ERROR_STOP on
\encoding UTF8

-- CREATE DATABASE northwind_elt;

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.categories (
    category_id INT,
    category_name VARCHAR(25),
    description VARCHAR(255),
    _source_file TEXT DEFAULT 'categories.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.customers (
    customer_id INT,
    customer_name VARCHAR(50),
    contact_name VARCHAR(50),
    address VARCHAR(50),
    city VARCHAR(20),
    postal_code VARCHAR(10),     
    country VARCHAR(15),
    _source_file TEXT DEFAULT 'customers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.employees (
    employee_id INT,
    last_name VARCHAR(15),
    first_name VARCHAR(15),
    birth_date TIMESTAMP,
    photo VARCHAR(25),
    notes VARCHAR(1024),
    _source_file TEXT DEFAULT 'employees.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.shippers (
    shipper_id INT,
    shipper_name VARCHAR(25),
    phone VARCHAR(15),
    _source_file TEXT DEFAULT 'shippers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.suppliers (
    supplier_id INT,
    supplier_name VARCHAR(50),
    contact_name VARCHAR(50),
    address VARCHAR(50),
    city VARCHAR(20),
    postal_code VARCHAR(10),
    country VARCHAR(15),
    phone VARCHAR(15),
    _source_file TEXT DEFAULT 'suppliers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.products (
    product_id INT,
    product_name VARCHAR(50),
    supplier_id INT,
    category_id INT,
    unit VARCHAR(25),
    price NUMERIC(10,2),          
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.orders (
    order_id INT,
    customer_id INT,
    employee_id INT,
    order_date TIMESTAMP,
    shipper_id INT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.order_details (
    order_detail_id INT,
    order_id INT,
    product_id INT,
    quantity INT,
    _source_file TEXT DEFAULT 'orderdetails.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

BEGIN;

TRUNCATE bronze.categories,
         bronze.customers,
         bronze.employees,
         bronze.shippers,
         bronze.suppliers,
         bronze.products,
         bronze.orders,
         bronze.order_details;

-- CSV súbory majú oddeľovač ';'
\COPY bronze.categories (category_id, category_name, description) FROM 'data/categories.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');
\COPY bronze.customers (customer_id, customer_name, contact_name, address, city, postal_code, country) FROM 'data/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');
\COPY bronze.employees (employee_id, last_name, first_name, birth_date, photo, notes) FROM 'data/employees.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');
\COPY bronze.shippers (shipper_id, shipper_name, phone) FROM 'data/shippers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');
\COPY bronze.suppliers (supplier_id, supplier_name, contact_name, address, city, postal_code, country, phone) FROM 'data/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');
\COPY bronze.products (product_id, product_name, supplier_id, category_id, unit, price) FROM 'data/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');
\COPY bronze.orders (order_id, customer_id, employee_id, order_date, shipper_id) FROM 'data/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');
\COPY bronze.order_details (order_detail_id, order_id, product_id, quantity) FROM 'data/orderdetails.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

COMMIT;

