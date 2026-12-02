-- 11_stats_of_sales_based_of_region.sql

-- súhrnný report, ktorý poskytne základné štatistiky predaja pre jednotlivé regióny
-- pre každý región treba vypočítať celkovú hodnotu predaja, priemernú hodnotu poskytnutej zľavy, počet objednávok
-- každý región sa má vo výsledku nachádzať iba raz a všetky tri metriky majú byť vypočítané vrámci jedného SQL dotazu

SELECT
    c.region,
    COALESCE(SUM(o.sales), 0) AS total_sales,
    AVG(o.discount) AS average_discount,
    COUNT(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region
ORDER BY c.region;