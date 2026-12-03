SELECT
    b.publisher,
    COUNT(*) AS rating_count,
    COUNT(DISTINCT b.isbn) AS book_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
WHERE b.publisher <> 'unknown'
GROUP BY b.publisher
