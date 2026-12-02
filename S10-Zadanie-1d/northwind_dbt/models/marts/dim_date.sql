SELECT DISTINCT
    TO_CHAR(order_date, 'YYYYMMDD')::INT AS date_id,
    order_date::DATE AS full_date,
    EXTRACT(YEAR FROM order_date)::INT AS year,
    EXTRACT(ISODOW FROM order_date)::INT AS day_id,
    EXTRACT(MONTH FROM order_date)::INT AS months_id,
    EXTRACT(HOUR FROM order_date)::INT AS hours_id,
    EXTRACT(MINUTE FROM order_date)::INT AS minute_id
FROM {{ ref('stg_orders') }}
WHERE order_date IS NOT NULL
