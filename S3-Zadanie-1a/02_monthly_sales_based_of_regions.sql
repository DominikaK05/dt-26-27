-- 02_monthly_sales_based_of_regions.sql

-- vytvoriť databázový pohľad regional_monthly_sales nad databázou superstore, ktorý bude poskytovať mesačný súhrn predaja pre jednotlivé regióny
-- pohľad vytvoriť nad tabuľkami customers a orders
-- vo výsledku pohľadu zobraziť: región zákazníka, mesiac objednávky (ako month), celkový predaj za daný region a mesiac (ako monthly_sales)
-- na zoskupenie dát podľa mesiaca použiť funkciu DATE_TRUNC()

CREATE VIEW regional_monthly_sales AS
SELECT c.region, DATE_TRUNC('month', o.order_date) AS month, SUM(o.sales) AS monthly_sales
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region, DATE_TRUNC('month', o.order_date);

-- overenie obsahu pohľadu/ zodpovedanie ulohy:

SELECT *
FROM regional_monthly_sales
WHERE region = 'West';