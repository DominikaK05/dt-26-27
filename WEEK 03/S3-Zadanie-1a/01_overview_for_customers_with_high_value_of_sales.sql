-- 01_overview_for_customers_with_high_value_of_sales.sql

-- vytvoriť databázový pohľad high_value_customers nad databázou superstore, ktorý bude poskytovať pripravený prehľad zákazníkov s celkovou hodnotou predaja vyššou ako 2000
-- podľad vytvoriť nad tabuľkami customers a orders
-- vo výsledku pohľadu zobraziť: identifikátor zákazníka, meno zákazníka, celkovú hodnotu jeho nákupov ako total_sales
-- pri výpočte najskôr prepojiť zákazníkov s objednávkami, následne zoskupiť údaje podľa zákazníka a vypočítať jeho celkový predaj
-- do pohľadu zahrnúť iba zákazníkov, ktorých výsledná hodnota total_sales je vyššia ako 2000
-- po vytvorení pohľadu overiť jeho obsah pomocou daného dotazu

CREATE VIEW high_value_customers AS
SELECT c.customer_id, c.customer_name, SUM(o.sales) AS total_sales
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.sales) > 2000;

-- overenie obsahu pohľadu:

SELECT *
FROM high_value_customers;