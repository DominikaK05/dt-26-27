-- 15_regions_without_flour_sales.sql

-- SQL dotaz, ktorý nájde regióny, v ktorých sa nikdy nepredal produkt z kategórie FLOUR
-- riešenie vytvoriť pomocou operátora NOT EXISTS a korelovaného vnoreného dotazu
-- pre každý región overiť, či v tabuľke neexistuje žiadna transakcia, ktorá patrí do rovnakého reiónu a zároveň má hodnotu Flour v stĺpci product_category
-- každý región zobraziť vo výsledku iba raz

SELECT DISTINCT region
FROM flourmills_sales db1
WHERE NOT EXISTS (
    SELECT 1
    FROM flourmills_sales
    WHERE region = db1.region
      AND product_category = 'Flour'
);