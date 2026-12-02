-- 02_sales_of_customer_for_the_last_14_days.sql

-- SQL dotaz, ktorý pre každý záznam vypočíta tržbu a zároveň zobrazí súčet tržieb daného zákazníka za posledných 14 dní vzhľadom 14 dní vzhľadom na dátum aktuálneho riadku
-- tržbu pre jeden riadok vypočítať ako quantity * unit_price
-- vo výsledku zobraziť: identifikátor zákazníka, číslo faktúry, dátum a čas faktúry, množstvo, jednotkovú cenu, tržbu aktuálneho riadku ako revenue, súčet tržieb za posledných 14 dní ako revenue_last_14_days
-- do výsledku zahrnúť iba záznamy, pri ktorých je customer_id vyplnené
-- na výpočet tržieb za posledných 14 dní použiť window function SUM() a vytvoriť časové okno samostatne pre každého zákazníka
-- výsledok zoradiť podľa identifikátora zákazníka a dátum faktúry

SELECT 
    customer_id, invoice_no, invoice_date, quantity, unit_price,
    quantity * unit_price AS revenue,
    SUM(quantity * unit_price) OVER (
        PARTITION BY customer_id 
        ORDER BY invoice_date 
        RANGE BETWEEN INTERVAL '14 DAYS' PRECEDING AND CURRENT ROW
    ) AS revenue_last_14_days
FROM retail_sales
WHERE customer_id IS NOT NULL
ORDER BY customer_id, invoice_date;