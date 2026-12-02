-- 14_categories_without_sales_over_500000.sql

-- SQL dotaz, ktorý nájde produktové kategórie, v ktorých neexistuje ani jedna transakcia s hodnotou vyššou ako 500000
-- riešenie vytvoriť pomocou operátora NOT EXISTS a korelovaného vnoreného dotazu
-- pre každú produktovú kategóriu overiť, či v nej neexistuje žiadny záznam, ktorého total_amount presahuje hodnotu 500000

SELECT DISTINCT product_category
FROM flourmills_sales db1
WHERE NOT EXISTS (
    SELECT 1
    FROM flourmills_sales
    WHERE product_category = db1.product_category
      AND total_amount > 500000
);