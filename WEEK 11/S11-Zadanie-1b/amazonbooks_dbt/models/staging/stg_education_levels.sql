SELECT
    education_id,
    TRIM(name) AS education_name
FROM {{ source('bronze', 'education_levels') }}
