-- 04_div_of_customer_types_on_overall_sales.sql

-- zistenie, ktoré typy zákazníkov generujú najvyšší obrat a aký percentuálny podiel celkového predaja jednotlivé typy predstavujú
-- vytvoriť SQL riešenie pomocou dvoch CTE 
-- v prvom CTE: zoskupiť údaje podľa customer_type, vypočítať celkový predaj každého typu zákazníka, výslednú hodnotu pomenovať revenue
-- v druhom CTE: zachovať typ zákazníka a jeho hodnotu revenue, pomocou window function vypočítať celkový predaj všetkých typov zákazníkov ako total_revenue, vypočítať percentuálny podiel každého typu zákazníka na celkovom predaji a výsledok zaokrúhliť na dve desatinné miesta, percentuálnu hodnotu pomenovať revenue_percentage
-- v hlavnom dotaze zobraziť: customer_type, revenue, total_revenue, revenue_percentage
-- výsledok zoradiť podľa hodnoty revenue od najvyššej po najnižšiu

WITH customer_revenue AS (
    SELECT customer_type, SUM(total_amount) AS revenue
    FROM flourmills_sales
    GROUP BY customer_type
), revenue_summary AS (
    SELECT customer_type, revenue, SUM(revenue) OVER () AS total_revenue, ROUND((revenue / SUM(revenue) OVER ()) * 100, 2) AS revenue_percentage
    FROM customer_revenue
)
SELECT customer_type, revenue, total_revenue, revenue_percentage
FROM revenue_summary
ORDER BY revenue DESC;