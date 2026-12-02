-- 04_sales_based_of_regions.sql

-- výsledok zobrazuje celkovú hodnotu predaja pre každý region
-- vo výsledku sa musia nachádzať aj regiony zákazníkov, ktorí zatiaľ nemajú žiadnu objednávku
-- vo výsledku sa zobrazí región, celková hodnota predaja

SELECT c.region, COALESCE(SUM(o.sales), 0) AS total_sales 
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region
ORDER BY c.region;