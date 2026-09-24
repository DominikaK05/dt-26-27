-- 07_region_sales.sql

-- prehľad o celkovej hodnote predaja v jednotlivých regiónoch
-- SQL dotaz, ktorý prepojí údaje o objednávkach so zákazníkmi a vypočíta súčet predaja pre každý región
-- výsledok musí obsahovať region zákazníka, celkovú hodnotu predaja v danom regione
-- každý region sa má vo výsledku nachádzať iba raz 

SELECT c.region, COALESCE(SUM(o.sales), 0) AS total_sales
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region
ORDER BY c.region;