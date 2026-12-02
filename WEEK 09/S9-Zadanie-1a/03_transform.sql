\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS gold;

-- ---------- TABUĽKY ----------

CREATE TABLE IF NOT EXISTS gold.dim_user (
    user_id INT NOT NULL UNIQUE,
    gender CHAR(1) NOT NULL CHECK (gender IN ('M', 'F')),
    zip_code VARCHAR(10),
    age_group VARCHAR(20) NOT NULL,
    occupation VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_movies (
    movie_id INT NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    release_year INT,
    genre_name VARCHAR(200) NOT NULL -- všetky žánre v jednom riadku
);

CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_id INT PRIMARY KEY,
    rated_at DATE NOT NULL UNIQUE,
    day INT NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    week INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    quarter INT NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_time (
    time_id INT PRIMARY KEY,
    rated_time TIME NOT NULL UNIQUE,
    hour INT NOT NULL,
    minute INT NOT NULL,
    second INT NOT NULL,
    time_of_day VARCHAR(10) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.fact_rating (
    rating_id INT PRIMARY KEY,
    user_id INT NOT NULL REFERENCES gold.dim_user (user_id),
    movie_id INT NOT NULL REFERENCES gold.dim_movies (movie_id),
    date_id INT NOT NULL REFERENCES gold.dim_date (date_id),
    time_id INT NOT NULL REFERENCES gold.dim_time (time_id),
    rating NUMERIC(2,1) NOT NULL CHECK (rating BETWEEN 1 AND 5),
    rating_count INT NOT NULL,
    rating_percentage INT NOT NULL
);

-- ---------- INDEXY NA CUDZIE KĽÚČE (Postgres ich nevytvára automaticky) ----------

CREATE INDEX IF NOT EXISTS idx_fact_rating_user_id  ON gold.fact_rating (user_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_movie_id ON gold.fact_rating (movie_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_date_id  ON gold.fact_rating (date_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_time_id  ON gold.fact_rating (time_id);

-- ---------- NAPLNENIE ----------

BEGIN;

TRUNCATE gold.fact_rating,
         gold.dim_user,
         gold.dim_movies,
         gold.dim_date,
         gold.dim_time;

-- dim_user
INSERT INTO gold.dim_user (user_id, gender, zip_code, age_group, occupation)
SELECT
    u.user_id,
    u.gender,
    u.zip_code,
    COALESCE(a.age_group_name, 'unknown'),
    COALESCE(o.occupation_name, 'unknown')
FROM silver.stg_users u
LEFT JOIN silver.stg_age_group a ON a.age_group_id = u.age
LEFT JOIN silver.stg_occupations o ON o.occupation_id = u.occupation_id
ORDER BY u.user_id;

-- dim_movies (všetky žánre filmu v jednom riadku)
INSERT INTO gold.dim_movies (movie_id, title, release_year, genre_name)
SELECT
    m.movie_id,
    m.title,
    m.release_year,
    COALESCE(STRING_AGG(g.genre_name, ', ' ORDER BY g.genre_name), 'unknown')
FROM silver.stg_movies m
LEFT JOIN silver.stg_genres_movies gm ON gm.movie_id = m.movie_id
LEFT JOIN silver.stg_genres g ON g.genre_id = gm.genre_id
GROUP BY m.movie_id, m.title, m.release_year
ORDER BY m.movie_id;

-- dim_date (všetky dni od prvého po posledné hodnotenie)
INSERT INTO gold.dim_date (date_id, rated_at, day, month, year, day_of_week, day_name, week, month_name, quarter)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d,
    EXTRACT(day FROM d)::INT,
    EXTRACT(month FROM d)::INT,
    EXTRACT(year FROM d)::INT,
    EXTRACT(isodow FROM d)::INT,
    TRIM(TO_CHAR(d, 'Day')),
    EXTRACT(week FROM d)::INT,
    TRIM(TO_CHAR(d, 'Month')),
    EXTRACT(quarter FROM d)::INT
FROM (
    SELECT gs::DATE AS d
    FROM GENERATE_SERIES(
        (SELECT MIN(rated_at)::DATE FROM silver.stg_ratings),
        (SELECT MAX(rated_at)::DATE FROM silver.stg_ratings),
        INTERVAL '1 day'
    ) AS gs
) AS days;

-- dim_time (všetky sekundy jedného dňa)
INSERT INTO gold.dim_time (time_id, rated_time, hour, minute, second, time_of_day)
SELECT
    (sec / 3600) * 10000 + ((sec / 60) % 60) * 100 + (sec % 60),
    MAKE_TIME(sec / 3600, (sec / 60) % 60, sec % 60),
    sec / 3600,
    (sec / 60) % 60,
    sec % 60,
    CASE
        WHEN sec / 3600 BETWEEN 5 AND 11 THEN 'morning'
        WHEN sec / 3600 BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN sec / 3600 BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END
FROM GENERATE_SERIES(0, 86399) AS gs(sec);

-- fact_rating
-- rating_count      = počet hodnotení daného filmu
-- rating_percentage = % hodnotení filmu, ktoré majú rovnakú hodnotu ako toto hodnotenie
INSERT INTO gold.fact_rating (rating_id, user_id, movie_id, date_id, time_id, rating, rating_count, rating_percentage)
SELECT
    r.rating_id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT,
    r.rating,
    COUNT(*) OVER (PARTITION BY r.movie_id),
    ROUND(100.0 * COUNT(*) OVER (PARTITION BY r.movie_id, r.rating)
                / COUNT(*) OVER (PARTITION BY r.movie_id))::INT
FROM silver.stg_ratings r;

COMMIT;

-- kontrola
SELECT 'dim_user' AS tabulka, count(*) FROM gold.dim_user
UNION ALL SELECT 'dim_movies', count(*) FROM gold.dim_movies
UNION ALL SELECT 'dim_date', count(*) FROM gold.dim_date
UNION ALL SELECT 'dim_time', count(*) FROM gold.dim_time
UNION ALL SELECT 'fact_rating', count(*) FROM gold.fact_rating;
