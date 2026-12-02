SELECT
    DATE_TRUNC('month', d.full_date)::DATE AS sales_month,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_price), 2) AS revenue
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.full_date)
