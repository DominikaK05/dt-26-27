SELECT rating_id, rating
FROM {{ ref('fact_ratings') }}
WHERE rating < 1 OR rating > 5
