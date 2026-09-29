-- 02_transaction_over_avg.sql

-- SQL dotaz, ktorý nájde všetky transakcie, ktorých hodnota presahuje priemernú hodnotu všetkých transakcií v tabulke flourmills_sales
-- priemernú hodnotu nevypočítať samostatne ani ju nevkladať do dotazu ako konkrétne číslo
-- vypočítať pomocou vnoreného dotazu v časti WHERE
-- vo výsledku sa zobrazuje názov produktu, hodnotu transakcie

SELECT product_name, total_amount
FROM flourmills_sales
WHERE total_amount > (SELECT AVG(total_amount) FROM flourmills_sales);