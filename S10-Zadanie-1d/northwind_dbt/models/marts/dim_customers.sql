SELECT
    c.customer_id,
    c.customer_name AS company_name,
    SPLIT_PART(c.contact_name, ' ', 1) AS customer_name,
    CASE
        WHEN POSITION(' ' IN c.contact_name) > 0
        THEN TRIM(SUBSTRING(c.contact_name FROM POSITION(' ' IN c.contact_name) + 1))
    END AS customer_surname,
    a.adress_id,
    ci.city_id,
    co.country_id
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('sdim_adress') }} a
    ON a.adress IS NOT DISTINCT FROM c.address
   AND a.postal_code IS NOT DISTINCT FROM c.postal_code
LEFT JOIN {{ ref('sdim_city') }} ci ON ci.city_name = c.city
LEFT JOIN {{ ref('sdim_country') }} co ON co.country_name = c.country
