-- 02_filter_orders.sql

-- SQL dotaz na zobrazenie všetkých objednávok s hodnotou predaja vyššou ako 500
-- výsledok má zobraziť identifikator objednavky, meno zákazníka a hodnotu predaja
-- výsledok má byť zoradený podľa hodnoty predaja od najvyššej po najnižšiu

SELECT order_id, c.customer_name, sales FROM orders
JOIN customers c ON orders.customer_id = c.customer_id
WHERE sales > 500
ORDER BY sales DESC;