-- 02_sales_of_product_categories.sql

-- SQL dotaz pomocou CTE, ktorý vypočíta celkový predaj pre jednotlivé produktové kategórie
-- v CTE vytvoriť pomenovaný medzivýsledok category_sales, v ktorom: zoskupíte údaje podľa product_category ; vypočítate súčet stĺpca total_amount pre každú kategóriu
-- v hlavnom dotaze zobraziť všetky kategórie a výsledok zoradiť podľa celkového predaja od najvyššieho po najnižší

WITH category_sales AS (
    SELECT 
        product_category,
        SUM(total_amount) AS total_sales
    FROM flourmills_sales
    GROUP BY product_category
)
SELECT 
    product_category,
    total_sales
FROM category_sales
ORDER BY total_sales DESC;