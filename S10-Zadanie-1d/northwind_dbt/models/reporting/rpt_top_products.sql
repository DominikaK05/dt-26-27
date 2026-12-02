SELECT
    p.product_name,
    c.category_name,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_price), 2) AS revenue
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_products') }} p ON p.product_id = f.product_id
JOIN {{ ref('sdim_categories') }} c ON c.category_id = p.category_id
GROUP BY p.product_name, c.category_name
