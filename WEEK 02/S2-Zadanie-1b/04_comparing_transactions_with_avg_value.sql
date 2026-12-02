-- 04_comparing_transactions_with_avg_value.sql

-- SQL dotaz, ktorý pri každej transakcii zobrazí jej hodnotu spolu s priemernou hodnotou všetkých transakcii v tabuľke flourmills_sales
-- priemernú hodnotu vypočítať pomocou vnoreného dotazu priamo v časti SELECT
-- vo výsledku zobraziť: názov produktu ; hodnotu konkrétnej transakcie ; priemernú hodnotu transakcií ako nový stĺpec

SELECT 
    product_name, 
    total_amount AS transaction_value, 
    (SELECT AVG(total_amount) FROM flourmills_sales) AS average_transaction_value
FROM flourmills_sales;