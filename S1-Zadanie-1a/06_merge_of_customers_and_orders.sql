-- 06_merge_of_customers_and_orders.sql

-- SQL dotaz, ktorí zobrazí všetkých zákazníkov aj všetky objednávky
-- vo výsledku musia ZOSTAŤ zákazníci, ktorý nemajú žiadnu objednávku A objednávky, ku ktorým neexistuje zodpovedajúci zákazník
-- vo výsledku sa ZOBRAZÍ meno zákazníka, identifikátor objednávky, hodnota predaja

SELECT c.customer_name, o.order_id, o.sales
FROM customers c
FULL OUTER JOIN orders o ON c.customer_id = o.customer_id;
