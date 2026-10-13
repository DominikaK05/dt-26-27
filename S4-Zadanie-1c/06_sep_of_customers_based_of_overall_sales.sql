--06_sep_of_customers_based_of_overall_sales.sql

-- SQL dotaz, ktorý najskôr pre každého zákazníka vypočíta jeho celkovú hodnotu predaja a následne zákazníkov rozdelí do štyroch kvartilov podľa tejto hodnoty
-- celkovú hodnotu predaja zákazníka vypočítať ako súčet: quantity * unit_price
-- do výpočtu zahrnúť iba záznamy, pri ktorých je customer_id vyplnené
-- po vypočítaní celkového predaja každého zákazníka použiť window function NTILE(4), ktorá rozdelí zákazníkov do štyroch približne rovnako veľkých skupín
-- zákazníkov pre rozdelovaní zoradiť podľa celkového predaja od najvyššej hodnoty po najnižšiu
-- vo výsledku zobraziť: identifikátor zákazníka, celkovú hodnotu jeho predaja ako total_amount, číslo kvartilu ako sales_quartile
-- výsledok zoradiť podľa celkového predaja zostupne

WITH customer_sales AS (
    SELECT 
        customer_id,
        SUM(quantity * unit_price) AS total_amount
    FROM retail_sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)
SELECT 
    customer_id,
    total_amount,
    NTILE(4) OVER (ORDER BY total_amount DESC) AS sales_quartile
FROM customer_sales
ORDER BY total_amount DESC;