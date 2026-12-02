{{ config(
    indexes=[
        {'columns': ['date_id']},
        {'columns': ['customer_id']},
        {'columns': ['employee_id']},
        {'columns': ['product_id']}
    ]
) }}

SELECT
    od.order_detail_id,
    o.order_id,
    d.date_id,
    dc.customer_id,
    de.employee_id,
    dp.product_id,
    od.quantity,
    dp.price,
    (od.quantity * dp.price) AS total_price
FROM {{ ref('stg_order_details') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('dim_date') }} d ON d.date_id = TO_CHAR(o.order_date, 'YYYYMMDD')::INT
JOIN {{ ref('dim_customers') }} dc ON dc.customer_id = o.customer_id
JOIN {{ ref('dim_employees') }} de ON de.employee_id = o.employee_id
JOIN {{ ref('dim_products') }} dp ON dp.product_id = od.product_id
