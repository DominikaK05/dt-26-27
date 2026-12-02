SELECT
    customer_id,
    TRIM(customer_name) AS customer_name,
    TRIM(contact_name)  AS contact_name,
    TRIM(address)       AS address,
    TRIM(city)          AS city,
    TRIM(postal_code)   AS postal_code,
    TRIM(country)       AS country
FROM {{ source('bronze', 'customers') }}
