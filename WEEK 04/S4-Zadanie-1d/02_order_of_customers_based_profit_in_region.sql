-- 02_order_of_customers_based_profit_in_region.sql

-- SQL dotaz, ktorý zoradí zákazníkov podľa ich celkového zisku v rámci jednotlivých regiónov
-- najskôr pre každého zákazníka vypočítať celkový zisk pomocou agregačnej funkcie SUM()
-- použiť dve window functions: RANK() – poradie zákazníka podľa celkového zisku v rámci jeho regiónu ; DENSE_RANK() – alternatívne poradie bez preskakovania nasledujúceho čísla pri zhodných hodnotách
-- obe funkcie aplikovať samostatne pre každý región pomocou PARTITION BY a zákazníkov zoradiť podľa celkového zisku zostupne
-- vo výsledku zobraziť: región, meno zákazníka, celkový zisk ako total_profit, poradie z funkcie RANK(), poradie z funkcie DENSE_RANK()

WITH customer_profit AS (
    SELECT c.region, c.customer_name, SUM(o.profit) AS total_profit
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.region, c.customer_name
)
SELECT region, customer_name, total_profit,
    RANK() OVER (PARTITION BY region ORDER BY total_profit DESC) AS profit_rank,
    DENSE_RANK() OVER (PARTITION BY region ORDER BY total_profit DESC) AS profit_dense_rank
FROM customer_profit
ORDER BY region, total_profit DESC;