-- 04_sales_based_of_products.sql

-- výsledok zobrazuje všetky produkty spolu s ich celkovou hodnotou predaja
-- vo výsledku sa musia nachádzať aj produkty, ktoré sa ešte nikdy nepredali
-- vo výsledku sa zobrazí názov produktu, celková hodnota predaja

SELECT p.product_name, COALESCE(SUM(o.sales), 0) AS total_sales
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY p.product_name;