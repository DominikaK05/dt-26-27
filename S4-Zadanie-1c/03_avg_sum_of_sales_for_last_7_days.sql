-- 03_avg_sum_of_sales_for_last_7_days.sql

-- SQL dotaz, ktorý pre každý záznam vypočíta priemerné predané množstvo produktu za posledných 7 dní vzhľadom na dátum aktuálnej faktúry
-- priemer počítať vždy samostatne pre kombináciu: produktu - stock_code ; krajiny - country
-- na výpočet použiť window function AVG() a časové okno, ktoré zahrnie všetky záznamy z obdobia 7 dní pred aktuálnym záznamom až po aktuálnym záznamom až po aktuálny záznam
-- použiť rámec RANGE, nie ROWS
-- do výpočtu zahrnúťniba záznamy, pri ktorých je hodnota quantity väčšia ako 1
-- vo výsledku zobraziť: kód produktu, krajinu, dátum a čas faktúry, predané množstvo, priemerné množstvo za posledných 7 dní ako avg_quantity_7_days
-- výsledný priemer zaokrúhliť na dve desatinné miesta a výsledok zoradiť podľa produktu, krajiny a dátumu faktúry

SELECT 
    stock_code, country, invoice_date, quantity,
    ROUND(AVG(quantity) OVER (
        PARTITION BY stock_code, country 
        ORDER BY invoice_date 
        RANGE BETWEEN INTERVAL '7 DAYS' PRECEDING AND CURRENT ROW
    ), 2) AS avg_quantity_7_days
FROM retail_sales
WHERE quantity > 1
ORDER BY stock_code, country, invoice_date;