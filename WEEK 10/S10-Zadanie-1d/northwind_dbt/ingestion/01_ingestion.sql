-- Active: 1795004025368@@127.0.0.1@5432@northwind_dbt

\encoding UTF8

-- 1. Schéma bronze

CREATE SCHEMA IF NOT EXISTS bronze;
DROP TABLE IF EXISTS bronze.order_details CASCADE;
DROP TABLE IF EXISTS bronze.orders        CASCADE;
DROP TABLE IF EXISTS bronze.products      CASCADE;
DROP TABLE IF EXISTS bronze.suppliers     CASCADE;
DROP TABLE IF EXISTS bronze.shippers      CASCADE;
DROP TABLE IF EXISTS bronze.employees     CASCADE;
DROP TABLE IF EXISTS bronze.customers     CASCADE;
DROP TABLE IF EXISTS bronze.categories    CASCADE;

CREATE TABLE bronze.categories (
    category_id     INT,
    category_name   VARCHAR(25),
    description     VARCHAR(255)
);

CREATE TABLE bronze.customers (
    customer_id     INT,
    customer_name   VARCHAR(50),
    contact_name    VARCHAR(50),
    address         VARCHAR(50),
    city            VARCHAR(45),
    postal_code     VARCHAR(10),  
    country         VARCHAR(45)
);

CREATE TABLE bronze.employees (
    employee_id     INT,
    last_name       VARCHAR(25),
    first_name      VARCHAR(45),
    birth_date      DATE,
    photo           VARCHAR(25),
    notes           VARCHAR(1024)
);

CREATE TABLE bronze.shippers (
    shipper_id      INT,
    shipper_name    VARCHAR(25),
    phone           VARCHAR(15)
);

CREATE TABLE bronze.suppliers (
    supplier_id     INT,
    supplier_name   VARCHAR(50),
    contact_name    VARCHAR(50),
    address         VARCHAR(50),
    city            VARCHAR(45),
    postal_code     VARCHAR(10),
    country         VARCHAR(45),
    phone           VARCHAR(15)
);

CREATE TABLE bronze.products (
    product_id      INT,
    product_name    VARCHAR(50),
    supplier_id     INT,
    category_id     INT,
    unit            VARCHAR(25),
    price           NUMERIC(10,2)  
);

CREATE TABLE bronze.orders (
    order_id        INT,
    customer_id     INT,
    employee_id     INT,
    order_date      TIMESTAMP,
    shipper_id      INT
);

CREATE TABLE bronze.order_details (
    order_detail_id INT,
    order_id        INT,
    product_id      INT,
    quantity        INT
);

\COPY bronze.categories    FROM 'data/categories.csv'    WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.customers     FROM 'data/customers.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.employees     FROM 'data/employees.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.shippers      FROM 'data/shippers.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.suppliers     FROM 'data/suppliers.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.products      FROM 'data/products.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.orders        FROM 'data/orders.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.order_details FROM 'data/order_details.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

