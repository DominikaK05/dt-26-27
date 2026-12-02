-- Tržby po mesiacoch 
SELECT sales_month, revenue
FROM dbt_reporting.rpt_sales_by_month
ORDER BY sales_month;

-- Najpredávanejšie produkty
SELECT product_name, revenue
FROM dbt_reporting.rpt_top_products
ORDER BY revenue DESC
LIMIT 10;

-- Tržby podľa krajín
SELECT country_name, revenue
FROM dbt_reporting.rpt_sales_by_country
ORDER BY revenue DESC;