SELECT
    isbn,
    title,
    COALESCE(author, 'unknown') AS author,
    release_year,
    COALESCE(publisher, 'unknown') AS publisher
FROM {{ ref('stg_books') }}
