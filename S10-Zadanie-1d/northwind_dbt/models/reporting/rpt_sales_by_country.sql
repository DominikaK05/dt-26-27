SELECT
    co.country_name,
    COUNT(DISTINCT f.customer_id) AS customer_count,
    COUNT(DISTINCT f.order_id) AS order_count,
    ROUND(SUM(f.total_price), 2) AS revenue
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_customers') }} c ON c.customer_id = f.customer_id
JOIN {{ ref('sdim_country') }} co ON co.country_id = c.country_id
GROUP BY co.country_name
