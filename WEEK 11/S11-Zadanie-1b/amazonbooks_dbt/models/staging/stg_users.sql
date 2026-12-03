SELECT
    user_id,
    TRIM(first_name)    AS first_name,
    TRIM(last_name)     AS last_name,
    age,
    INITCAP(TRIM(gender)) AS gender,
    occupation_id,
    education_id
FROM {{ source('bronze', 'users') }}
