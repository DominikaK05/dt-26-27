-- 10_products_sold_in_months.sql

-- SQL dotaz, ktorý nájde transakcie produktov, ktoré boli predané vo viac ako jednom rôznom mesiaci
-- riešenie vytvoriť pomocou EXISTS a korelovaného vnoreného dotazu
-- pre každý riadok vonkajšieho dotazu overiť, či pre rovnaký produkt existujú transakcie vo viac ako jednom mesiaci
-- pri určovaní počtu mesiacov pracovať s počtom rôznych mesiacov, nie s počtom samotných transakcii

SELECT
    product_name,
    sale_date
FROM flourmills_sales db1
WHERE EXISTS (
    SELECT 1
    FROM flourmills_sales db2
    WHERE db2.product_name = db1.product_name
    GROUP BY db2.product_name
    HAVING COUNT(DISTINCT EXTRACT(MONTH FROM db2.sale_date)) > 1
);