-- 03_sep_of_customers_based_of_sales.sql

-- SQL dotaz, ktorý rozdelí zákazníkov do štyroch kvartilov podľa ich celkového predaja
-- najskôr pre každého zákazníka vypočítať celkový predaj pomocou agregačnej funkcie SUM()
-- následne použiť window function NTILE(4), ktorá rozdelí zoradené riadky do štyroch približne rovnako veľkých skupín
-- pri zoradení podľa celkového predaja zostupne bude: quartile 1 obsahovať zákazníkov, quartile 3 zákazníkov s nižším predajom, quartile 4 zákazníkov s najnižším predajom
-- vo výsledku zobraziť: meno zákazníka, jeho celkový predaj ako total_sales, číslo kvartilu ako quartile

WITH customer_sales AS (
    SELECT c.customer_id, c.customer_name, SUM(o.sales) AS total_sales,
        NTILE(4) OVER (ORDER BY SUM(o.sales) DESC) AS quartile
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT customer_name, total_sales, quartile
FROM customer_sales;