SELECT DISTINCT
    TO_CHAR(rated_at, 'YYYYMMDD')::INT AS date_id,
    DATE_TRUNC('day', rated_at) AS rated_at,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    TO_CHAR(rated_at, 'TMMonth') AS month_name,
    EXTRACT(QUARTER FROM rated_at)::INT AS quarter,
    EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(ISODOW FROM rated_at)::INT AS weekday
FROM {{ ref('stg_ratings') }}
