-- Čistenie: orezanie medzier, HTML entita &amp;, prázdne reťazce na NULL,
-- neplatné roky vydania (0, budúcnosť) na NULL a odstránenie duplicitného ISBN.
WITH cleaned AS (
    SELECT
        TRIM(isbn) AS isbn,
        TRIM(REPLACE(title, '&amp;', '&')) AS title,
        NULLIF(TRIM(REPLACE(author, '&amp;', '&')), '') AS author,
        CASE
            WHEN TRIM(release_year) ~ '^[0-9]{4}$' THEN TRIM(release_year)::INT
        END AS release_year_raw,
        NULLIF(TRIM(REPLACE(publisher, '&amp;', '&')), '') AS publisher
    FROM {{ source('bronze', 'books') }}
),

validated AS (
    SELECT
        isbn,
        title,
        author,
        CASE
            WHEN release_year_raw BETWEEN 1900 AND EXTRACT(YEAR FROM CURRENT_DATE)::INT
            THEN release_year_raw
        END AS release_year,
        publisher,
        ROW_NUMBER() OVER (PARTITION BY isbn ORDER BY title, author, publisher) AS row_num
    FROM cleaned
)

SELECT
    isbn,
    title,
    author,
    release_year,
    publisher
FROM validated
WHERE row_num = 1
