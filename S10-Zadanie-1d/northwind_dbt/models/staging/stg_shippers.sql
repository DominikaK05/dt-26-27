SELECT
    shipper_id,
    TRIM(shipper_name) AS shipper_name,
    TRIM(phone)        AS phone
FROM {{ source('bronze', 'shippers') }}
