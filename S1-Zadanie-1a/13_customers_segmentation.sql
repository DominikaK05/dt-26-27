-- 13_customers_segmentation.sql

-- súhrnný report zákazníkov, ktorý umožní porovnať ich nákupné správanie a identifikovať najhodnotnejších zákazníkov
-- pre každého zákazníka treba vypočítať celkovú hodnotu jeho nákupov; priemernú zľavu,ktorú získal; počet jeho objednávok
-- zákazníci sa delia do dvoch skupín: 1/ VIP -> zákazník, ktorého celková hodnota nákupov je vyššia ako 2500; 2/ REGULAR -> všetci ostatný zákazníci
-- výsledok musí zobrazovať meno zákazníka, celkový predaj, priemernú zľavu, počet objednávok, typ zákazníka (VIP alebo REGULAR)
-- výsledok zoradiť podľa celkovej hodnoty nákupov od najvyššej po najnižšiu

SELECT
    c.customer_name,
    COALESCE(SUM(o.sales), 0) AS total_sales,
    COALESCE(AVG(o.discount), 0) AS average_discount,
    COUNT(o.order_id) AS order_count,
    CASE WHEN COALESCE(SUM(o.sales), 0) > 2500 THEN 'VIP' ELSE 'REGULAR' END AS customer_type
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC;