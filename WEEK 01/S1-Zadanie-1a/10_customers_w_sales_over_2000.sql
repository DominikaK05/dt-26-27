-- 10_customers_w_sales_over_2000.sql

-- SQL dotaz na identifikáciu zákazníkov, ktorí dosiahli celkovú hodnotu nákupov vyššiu ako 2000
-- SQL dotaz, ktorý najskôr vypočíta celkový predaj pre každého zákazníka a následne ponechá iba zákazníkov, ktorých výsledná suma presahuje hodnotu 2000
-- výsledok zobrazí meno zákazníka, celkovú hodnotu jeho nákupov

SELECT c.customer_name, SUM(o.sales) AS total_sales
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.sales) > 2000
ORDER BY total_sales DESC;