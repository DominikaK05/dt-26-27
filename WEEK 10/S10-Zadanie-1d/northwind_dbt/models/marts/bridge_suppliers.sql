SELECT
    s.supplier_id,
    s.supplier_name,
    s.contact_name,
    s.phone,
    a.adress_id,
    ci.city_id,
    co.country_id
FROM {{ ref('stg_suppliers') }} s
LEFT JOIN {{ ref('sdim_adress') }} a
    ON a.adress IS NOT DISTINCT FROM s.address
   AND a.postal_code IS NOT DISTINCT FROM s.postal_code
LEFT JOIN {{ ref('sdim_city') }} ci ON ci.city_name = s.city
LEFT JOIN {{ ref('sdim_country') }} co ON co.country_name = s.country
