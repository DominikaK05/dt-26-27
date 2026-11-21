\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS silver;

-- Typy sú už správne z bronze, tu sa len čistia texty a premenúvajú stĺpce.

CREATE OR REPLACE VIEW silver.stg_categories AS
SELECT
    category_id,
    TRIM(category_name) AS category_name,
    NULLIF(TRIM(description), '') AS description
FROM bronze.categories;

CREATE OR REPLACE VIEW silver.stg_customers AS
SELECT
    customer_id,
    TRIM(customer_name) AS company_name,
    SPLIT_PART(TRIM(contact_name), ' ', 1) AS customer_name,
    NULLIF(TRIM(SUBSTR(TRIM(contact_name),
        LENGTH(SPLIT_PART(TRIM(contact_name), ' ', 1)) + 1)), '') AS customer_surname,
    TRIM(address) AS address,
    TRIM(city) AS city,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    TRIM(country) AS country
FROM bronze.customers;

CREATE OR REPLACE VIEW silver.stg_employees AS
SELECT
    employee_id,
    TRIM(first_name) AS employee_name,
    TRIM(last_name) AS employee_surname,
    birth_date
FROM bronze.employees;

CREATE OR REPLACE VIEW silver.stg_shippers AS
SELECT
    shipper_id,
    TRIM(shipper_name) AS shipper_name,
    TRIM(phone) AS phone
FROM bronze.shippers;

CREATE OR REPLACE VIEW silver.stg_suppliers AS
SELECT
    supplier_id,
    TRIM(supplier_name) AS supplier_name,
    TRIM(contact_name) AS contact_name,
    TRIM(phone) AS phone,
    TRIM(address) AS address,
    TRIM(city) AS city,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    TRIM(country) AS country
FROM bronze.suppliers;

CREATE OR REPLACE VIEW silver.stg_products AS
SELECT
    product_id,
    TRIM(product_name) AS product_name,
    NULLIF(TRIM(unit), '') AS unit,
    price,
    category_id,
    supplier_id
FROM bronze.products;

CREATE OR REPLACE VIEW silver.stg_orders AS
SELECT
    order_id,
    customer_id,
    employee_id,
    shipper_id,
    order_date
FROM bronze.orders;

CREATE OR REPLACE VIEW silver.stg_order_details AS
SELECT
    order_detail_id,
    order_id,
    product_id,
    quantity
FROM bronze.order_details;
