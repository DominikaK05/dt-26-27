-- 12_num_of_orders_based_of_value.sql

-- porovnávanie počtu objednávok s vyššou a nižšou hodnotou predaja v jednotlivých regiónoch
-- objednávky rozdelujeme do dvoch skupín: 1/ high-value -> objednávky s hodnotou predaja vyššou ako 1000 ; 2/ low-value -> objednávky s hodnotou menšou alebo rovnou 1000
-- pre každý region sa má zobrazovať názov regionu, počet high-value objednávok, počet low-value objednávok
-- výsledkom má byť jeden riadok pre každý region a dva samostatne počty objednávok

SELECT
    c.region,
    SUM(CASE WHEN o.sales > 1000 THEN 1 ELSE 0 END) AS high_value_orders,
    SUM(CASE WHEN o.sales <= 1000 THEN 1 ELSE 0 END) AS low_value_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region
ORDER BY c.region;