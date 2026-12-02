\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS gold;

-- ---------- TABUĽKY ----------

CREATE TABLE IF NOT EXISTS gold.sdim_days (
    dayID INT PRIMARY KEY,
    day_name VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_months (
    monthID INT PRIMARY KEY,
    month_name VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_hours (
    hoursID INT PRIMARY KEY,
    hour INT NOT NULL,
    hour_12 INT NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_minutes (
    minuteID INT PRIMARY KEY,
    minute INT NOT NULL,
    seconds INT NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_date (
    dateID INT PRIMARY KEY,
    year VARCHAR(4) NOT NULL,
    dayID INT NOT NULL REFERENCES gold.sdim_days (dayID),
    monthID INT NOT NULL REFERENCES gold.sdim_months (monthID),
    hoursID INT NOT NULL REFERENCES gold.sdim_hours (hoursID),
    minuteID INT NOT NULL REFERENCES gold.sdim_minutes (minuteID)
);

CREATE TABLE IF NOT EXISTS gold.sdim_country (
    countryID INT PRIMARY KEY,
    country_name VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_city (
    cityID INT PRIMARY KEY,
    city_name VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_address (
    adressID INT PRIMARY KEY,
    adress VARCHAR(50) NOT NULL,
    PostalCode VARCHAR(10)         
);

CREATE TABLE IF NOT EXISTS gold.dim_customers (
    customerID INT PRIMARY KEY,
    customer_name VARCHAR(45),
    customer_surname VARCHAR(45),
    adressID INT REFERENCES gold.sdim_address (adressID),
    cityID INT REFERENCES gold.sdim_city (cityID),
    countryID INT REFERENCES gold.sdim_country (countryID)
);

CREATE TABLE IF NOT EXISTS gold.dim_employees (
    employeesID INT PRIMARY KEY,
    employee_name VARCHAR(45),
    employee_surname VARCHAR(45),
    adressID INT REFERENCES gold.sdim_address (adressID),
    cityID INT REFERENCES gold.sdim_city (cityID),
    countryID INT REFERENCES gold.sdim_country (countryID)
);

CREATE TABLE IF NOT EXISTS gold.sdim_categories (
    categoryID INT PRIMARY KEY,
    category_name VARCHAR(25),
    description VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS gold.bridge_suppliers (
    supplierID INT PRIMARY KEY,
    supplierName VARCHAR(50),
    contactName VARCHAR(50),
    phone VARCHAR(15),
    adressID INT REFERENCES gold.sdim_address (adressID),
    cityID INT REFERENCES gold.sdim_city (cityID),
    countryID INT REFERENCES gold.sdim_country (countryID)
);

CREATE TABLE IF NOT EXISTS gold.dim_products (
    productID INT PRIMARY KEY,
    product_name VARCHAR(50),
    unit VARCHAR(25),
    price NUMERIC(10,2),           
    categoryID INT REFERENCES gold.sdim_categories (categoryID),
    supplierID INT REFERENCES gold.bridge_suppliers (supplierID)
);

-- fact table
CREATE TABLE IF NOT EXISTS gold.fact_orders (
    orderDetailID INT PRIMARY KEY,
    orderID INT NOT NULL,
    quantity INT,
    dateID INT NOT NULL REFERENCES gold.dim_date (dateID),
    customerID INT NOT NULL REFERENCES gold.dim_customers (customerID),
    employeesID INT NOT NULL REFERENCES gold.dim_employees (employeesID),
    productID INT NOT NULL REFERENCES gold.dim_products (productID)
);

-- ---------- INDEXY NA CUDZIE KĽÚČE (Postgres ich nevytvára automaticky) ----------

CREATE INDEX IF NOT EXISTS idx_fact_orders_date_id     ON gold.fact_orders (dateID);
CREATE INDEX IF NOT EXISTS idx_fact_orders_customer_id ON gold.fact_orders (customerID);
CREATE INDEX IF NOT EXISTS idx_fact_orders_employee_id ON gold.fact_orders (employeesID);
CREATE INDEX IF NOT EXISTS idx_fact_orders_product_id  ON gold.fact_orders (productID);

-- ---------- NAPLNENIE ----------

BEGIN;

TRUNCATE gold.fact_orders,
         gold.dim_products,
         gold.bridge_suppliers,
         gold.sdim_categories,
         gold.dim_employees,
         gold.dim_customers,
         gold.sdim_address,
         gold.sdim_city,
         gold.sdim_country,
         gold.dim_date,
         gold.sdim_minutes,
         gold.sdim_hours,
         gold.sdim_months,
         gold.sdim_days;

-- sdim_days 
INSERT INTO gold.sdim_days (dayID, day_name) VALUES
    (1, 'Monday'), (2, 'Tuesday'), (3, 'Wednesday'), (4, 'Thursday'),
    (5, 'Friday'), (6, 'Saturday'), (7, 'Sunday');

-- sdim_months
INSERT INTO gold.sdim_months (monthID, month_name) VALUES
    (1, 'January'), (2, 'February'), (3, 'March'), (4, 'April'),
    (5, 'May'), (6, 'June'), (7, 'July'), (8, 'August'),
    (9, 'September'), (10, 'October'), (11, 'November'), (12, 'December');

-- sdim_hours (hoursID = hodina + 1)
INSERT INTO gold.sdim_hours (hoursID, hour, hour_12)
SELECT h + 1, h, CASE WHEN h % 12 = 0 THEN 12 ELSE h % 12 END
FROM GENERATE_SERIES(0, 23) AS gs(h);

-- sdim_minutes 
INSERT INTO gold.sdim_minutes (minuteID, minute, seconds)
SELECT m + 1, m, 0
FROM GENERATE_SERIES(0, 59) AS gs(m);

-- dim_date 
INSERT INTO gold.dim_date (dateID, year, dayID, monthID, hoursID, minuteID)
SELECT
    ROW_NUMBER() OVER (ORDER BY y, d, mo, h, mi),
    y::TEXT, d, mo, h, mi
FROM (
    SELECT DISTINCT
        EXTRACT(year FROM order_date)::INT AS y,
        EXTRACT(isodow FROM order_date)::INT AS d,
        EXTRACT(month FROM order_date)::INT AS mo,
        EXTRACT(hour FROM order_date)::INT + 1 AS h,
        EXTRACT(minute FROM order_date)::INT + 1 AS mi
    FROM silver.stg_orders
) AS t;

-- sdim_country / sdim_city / sdim_address (zákazníci aj dodávatelia, UNION odstráni duplicity)
INSERT INTO gold.sdim_country (countryID, country_name)
SELECT ROW_NUMBER() OVER (ORDER BY country), country
FROM (
    SELECT country FROM silver.stg_customers
    UNION
    SELECT country FROM silver.stg_suppliers
) AS c;

INSERT INTO gold.sdim_city (cityID, city_name)
SELECT ROW_NUMBER() OVER (ORDER BY city), city
FROM (
    SELECT city FROM silver.stg_customers
    UNION
    SELECT city FROM silver.stg_suppliers
) AS c;

INSERT INTO gold.sdim_address (adressID, adress, PostalCode)
SELECT ROW_NUMBER() OVER (ORDER BY address, postal_code), address, postal_code
FROM (
    SELECT address, postal_code FROM silver.stg_customers
    UNION
    SELECT address, postal_code FROM silver.stg_suppliers
) AS a;

-- dim_customers
INSERT INTO gold.dim_customers (customerID, customer_name, customer_surname, adressID, cityID, countryID)
SELECT c.customer_id, c.customer_name, c.customer_surname, a.adressID, ci.cityID, co.countryID
FROM silver.stg_customers c
JOIN gold.sdim_address a ON a.adress = c.address AND a.PostalCode IS NOT DISTINCT FROM c.postal_code
JOIN gold.sdim_city ci ON ci.city_name = c.city
JOIN gold.sdim_country co ON co.country_name = c.country
ORDER BY c.customer_id;

-- dim_employees
INSERT INTO gold.dim_employees (employeesID, employee_name, employee_surname)
SELECT employee_id, employee_name, employee_surname
FROM silver.stg_employees
ORDER BY employee_id;

-- sdim_categories
INSERT INTO gold.sdim_categories (categoryID, category_name, description)
SELECT category_id, category_name, description
FROM silver.stg_categories
ORDER BY category_id;

-- bridge_suppliers
INSERT INTO gold.bridge_suppliers (supplierID, supplierName, contactName, phone, adressID, cityID, countryID)
SELECT s.supplier_id, s.supplier_name, s.contact_name, s.phone, a.adressID, ci.cityID, co.countryID
FROM silver.stg_suppliers s
JOIN gold.sdim_address a ON a.adress = s.address AND a.PostalCode IS NOT DISTINCT FROM s.postal_code
JOIN gold.sdim_city ci ON ci.city_name = s.city
JOIN gold.sdim_country co ON co.country_name = s.country
ORDER BY s.supplier_id;

-- dim_products
INSERT INTO gold.dim_products (productID, product_name, unit, price, categoryID, supplierID)
SELECT product_id, product_name, unit, price, category_id, supplier_id
FROM silver.stg_products
ORDER BY product_id;

-- fact_orders
INSERT INTO gold.fact_orders (orderDetailID, orderID, quantity, dateID, customerID, employeesID, productID)
SELECT
    od.order_detail_id,
    od.order_id,
    od.quantity,
    dd.dateID,
    o.customer_id,
    o.employee_id,
    od.product_id
FROM silver.stg_order_details od
JOIN silver.stg_orders o ON o.order_id = od.order_id
JOIN gold.dim_date dd
    ON  dd.year = EXTRACT(year FROM o.order_date)::INT::TEXT
    AND dd.dayID = EXTRACT(isodow FROM o.order_date)::INT
    AND dd.monthID = EXTRACT(month FROM o.order_date)::INT
    AND dd.hoursID = EXTRACT(hour FROM o.order_date)::INT + 1
    AND dd.minuteID = EXTRACT(minute FROM o.order_date)::INT + 1
ORDER BY od.order_detail_id;

COMMIT;

-- kontrola (fact_orders má mať 518 riadkov ako order_details)
SELECT 'dim_customers' AS tabulka, count(*) FROM gold.dim_customers
UNION ALL SELECT 'dim_employees', count(*) FROM gold.dim_employees
UNION ALL SELECT 'dim_products', count(*) FROM gold.dim_products
UNION ALL SELECT 'bridge_suppliers', count(*) FROM gold.bridge_suppliers
UNION ALL SELECT 'sdim_categories', count(*) FROM gold.sdim_categories
UNION ALL SELECT 'dim_date', count(*) FROM gold.dim_date
UNION ALL SELECT 'fact_orders', count(*) FROM gold.fact_orders;
