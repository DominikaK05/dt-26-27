-- 05_the_last_shopping_for_each_customer.sql

-- zistiť, kedy jednotliví zákazníci nakúpili naposledy a aký produkt bol súčasťou ich poslednej transakcie
-- vytvoriť riešenie pomocou CTE a window function ROW_NUMBER()
-- v CTE: pracovať s identifikátorom zákazníka, názvom produktu, dátumom predaja a hodnotou transakcie ; rozdeliť záznamy podľa customer_id ; transakcie každého zákazníka zoradiť podľa sales_date zostupne ; pomocou ROW_NUMBER() priradiť najnovšej transakcii každého zákazníka hodnotu 1
-- v hlavnom dotaze zobraziť iba poslednú transakciu každého zákazníka a výsledok zoradiť podľa customer_id vzostupne

WITH latest_purchases AS (
    SELECT customer_id, product_name, sales_date, total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id 
            ORDER BY sales_date DESC
        ) AS rn
    FROM flourmills_sales
)
SELECT customer_id, product_name, sales_date, total_amount
FROM latest_purchases
WHERE rn = 1
ORDER BY customer_id ASC;