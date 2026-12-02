SELECT
    ROW_NUMBER() OVER (ORDER BY adress, postal_code)::INT AS adress_id,
    adress,
    postal_code
FROM (
    SELECT address AS adress, postal_code FROM {{ ref('stg_customers') }}
    UNION
    SELECT address, postal_code FROM {{ ref('stg_suppliers') }}
) a
