{{ config(
    indexes=[
        {'columns': ['user_id']},
        {'columns': ['isbn']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
) }}

SELECT
    r.rating_id,
    du.user_id,
    db.isbn,
    dd.date_id,
    dt.time_id,
    r.rating
FROM {{ ref('stg_ratings') }} r
JOIN {{ ref('dim_user') }} du ON du.user_id = r.user_id
JOIN {{ ref('dim_book') }} db ON db.isbn = r.isbn
JOIN {{ ref('dim_date') }} dd ON dd.date_id = TO_CHAR(r.rated_at, 'YYYYMMDD')::INT
JOIN {{ ref('dim_time') }} dt ON dt.time_id = TO_CHAR(r.rated_at, 'HH24MISS')::INT
