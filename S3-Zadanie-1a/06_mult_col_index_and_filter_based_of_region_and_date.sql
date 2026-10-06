-- 06_mult_col_index_and_filter_based_of_region_and_date.sql

-- vytvoriť viacstĺpcový index nad tabuľkou orders, ktorý bude obsahovať stĺpce customer_id a order_date
-- index pomenovať: idx_orders_region_category
-- následne vytvoriť SQL dotaz, ktorý prepojí tabuľky orders a customers a zobrazí iba objednávky z regiónu West, ktoré boli vytvorené od 2024-01-01

CREATE INDEX idx_orders_region_category ON orders(customer_id, order_date);

SELECT *
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.region = 'West' AND o.order_date >= '2024-01-01';

-- overenie obsahu pohľadu/ zodpovedanie ulohy:

SELECT o.profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.region = 'West'
  AND o.order_date >= '2024-01-01'
  AND c.customer_name = 'Customer_25';
