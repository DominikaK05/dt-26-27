SELECT
    ROW_NUMBER() OVER (ORDER BY country_name)::INT AS country_id,
    country_name
FROM (
    SELECT country AS country_name FROM {{ ref('stg_customers') }}
    UNION
    SELECT country FROM {{ ref('stg_suppliers') }}
) c
WHERE country_name IS NOT NULL
