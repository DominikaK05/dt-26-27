-- 01_last_two_orders_of_every_customer.sql

-- VŠETKY DOTAZY ROBIA S DATABÁZOU SUPERSTORE (VIĎ S1Z1a)

-- SQL dotaz, ktorý pre každého zákazníka zobrazí najnovšie dve objednávky
-- vo výsledku zobraziť: meno zákazníka, identifikátor objednávky, dátum objednávky
-- na určenie poradia objednávok použiť window function ROW_NUMBER()
-- číslovanie objednávok musí začínať od hodnoty 1 samostatne pre každého zákazníka a objednávky musia byť zoradené od najnovšej po najstaršiu
-- výsledok zoradiť podľa mena zákazníka a následne podľa poradia objednávky

WITH ranked_orders AS (
    SELECT 
        c.customer_name, o.order_id, o.order_date,
        ROW_NUMBER() OVER (PARTITION BY o.customer_id ORDER BY o.order_date DESC) AS rn
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
)
SELECT 
    customer_name, order_id, order_date
FROM ranked_orders
WHERE rn <= 2
ORDER BY customer_name, rn;