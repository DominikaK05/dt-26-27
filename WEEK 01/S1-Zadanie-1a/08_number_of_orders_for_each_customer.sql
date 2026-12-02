-- 08_number_of_orders_for_each_customer.sql

-- prehľad zákazníkov -> koľko objednávok vytvoril každý z nich
-- výsledok zobrazí meno zákazníka, počet jeho objednávok
--vo výsledku musia byť všetci zákazníci -> aj takí, ktorí zatiaľ nevytvorili žiadnu objednávku (v takom prípade má byť počet objednávok rovný 0)

SELECT c.customer_name, COUNT(o.order_id) AS number_of_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY number_of_orders DESC;