SELECT
    rating_id,
    TRIM(isbn) AS isbn,
    user_id,
    rating::NUMERIC(2,1) AS rating,
    rated_at
FROM {{ source('bronze', 'ratings') }}
