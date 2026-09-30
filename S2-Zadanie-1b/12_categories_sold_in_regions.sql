-- 12_categories_sold_in_regions.sql

-- SQL dotaz, ktorý identifikuje produktové kategórie predávané vo viac ako troch rôznych regiónoch
-- riešenie vytvoriť pomocou operátora EXITS a korelovaného vnoreného dotazu
-- pre každú ponukovú kategóriu overiť, v koľkých rôznych regiónoch sa nachádza -> do výsledku zahrnúť iba kategórie, ktoré sa predali vo viac ako troch regiónoch
-- každú kategóriu zobraziť vo výsledku iba raz

SELECT DISTINCT db1.product_category
FROM flourmills_sales db1
WHERE EXISTS (
    SELECT 1
    FROM flourmills_sales db2
    WHERE db2.product_category = db1.product_category
    GROUP BY db2.product_category
    HAVING COUNT(DISTINCT db2.region) > 3
);