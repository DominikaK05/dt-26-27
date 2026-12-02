-- 06_inactive_customers_for_the_past_90_days.sql

-- SQL dotaz, ktorý má identifikovať zákazníkov, ktorí nevytvorili žiadnu objednávku za posledných 90 dní, pričom do analýzy zahrňte iba zákazníkov, ktorí už v minulosti aspoň jednu objednávku vytvorili
-- nepoužívať aktuálny systémový dátum -> Hranicu 90 dní určiť vzhľadom na najnovší dátum objednávky nachádzajúci sa v datasete
-- pri riešení použiť window function MAX() spolu s OVER()
-- pre každého zákazníka potreba určiť: last_order_date – dátum jeho poslednej objednávky, latest_order_date – najnovší dátum objednávky v celom datasete
-- na výpočet poslednej objednávky zákazníka použiť princíp: MAX(order_date) OVER (PARTITION BY customer_id)
-- na získanie najnovšieho dátumu objednávky v celom datasete použiť rovnakú window function bez PARTITION BY
-- vo výsledku zobraziť: identifikátor zákazníka, meno zákazníka, dátum jeho poslednej objednávky
-- výsledok zoradiť podľa dátumu poslednej objednávky od najstaršej po najnovšiu

WITH customer_activity AS (
    SELECT DISTINCT c.customer_id, c.customer_name,
        MAX(o.order_date) OVER (PARTITION BY o.customer_id) AS last_order_date,
        MAX(o.order_date) OVER () AS latest_order_date
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
)
SELECT customer_id, customer_name, last_order_date
FROM customer_activity
WHERE last_order_date <= latest_order_date - INTERVAL '90 days'
ORDER BY last_order_date ASC;