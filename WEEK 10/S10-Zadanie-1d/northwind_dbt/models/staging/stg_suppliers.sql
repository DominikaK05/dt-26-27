SELECT
    supplier_id,
    TRIM(supplier_name) AS supplier_name,
    TRIM(contact_name)  AS contact_name,
    TRIM(address)       AS address,
    TRIM(city)          AS city,
    TRIM(postal_code)   AS postal_code,
    TRIM(country)       AS country,
    TRIM(phone)         AS phone
FROM {{ source('bronze', 'suppliers') }}
