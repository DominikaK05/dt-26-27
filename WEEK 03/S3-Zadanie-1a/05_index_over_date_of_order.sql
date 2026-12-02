-- 05_index_over_date_of_order.sql

-- vytvoriť index nad stĺpcom order_date v tabuľke orders v databáze superstore
-- index pomenovať idx_orders_order_date
-- následne vytvoriť SQL dotaz, ktorý vypočíta celkový predaj za jednotlivé mesiace
-- vo výsledku zobraziť: mesiac objednávky, súčet hodnoty predaja za daný mesiac
-- na zoskupenie objednávok podľa mesiaca použiť funkciu DATE_TRUNC() a výsledok zoradiť podľa mesiaca vzostupne

CREATE INDEX idx_orders_order_date ON orders(order_date);

SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(sales) AS monthly_sales
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month ASC;
