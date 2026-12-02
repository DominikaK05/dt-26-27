-- 07_categories_with_high_overall_sales.sql

-- SQL dotaz, ktorý najskôr vypočíta celkový predaj pre jednotlivé produktové kategórie a následne zobrazí tie kategórie, ktorých celkový predaj je vyšší ako 50000000
-- riešenie vytvoriť pomocou vnoreného dotazu v časti FROM 
-- vnútorný dotaz má: zoskupiť záznamy podľa product_category ; vypočítať súčet stĺpca total_amount pre každú kategóriu
-- vonkajší dotaz následne vyfiltruje iba tie kategórie, ktorých výsledný total_sales presahuje hodnotu 50000000
-- zoradiť kategórie, ktoré dotaz vráti, podľa hodnoty total_sales od najvyššej po najnižšiu 

SELECT product_category, total_sales
FROM (
    SELECT product_category,
           SUM(total_amount) AS total_sales
    FROM flourmills_sales
    GROUP BY product_category
) AS category_sales
WHERE total_sales > 50000000
ORDER BY total_sales DESC;