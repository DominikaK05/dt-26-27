SELECT
    ROW_NUMBER() OVER (ORDER BY city_name)::INT AS city_id,
    city_name
FROM (
    SELECT city AS city_name FROM {{ ref('stg_customers') }}
    UNION
    SELECT city FROM {{ ref('stg_suppliers') }}
) c
WHERE city_name IS NOT NULL
