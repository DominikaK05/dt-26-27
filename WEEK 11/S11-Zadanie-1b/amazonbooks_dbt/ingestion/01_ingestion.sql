-- Active: 1795004025368@@127.0.0.1@5432@amazonbooks_dbt

\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.ratings CASCADE;
DROP TABLE IF EXISTS bronze.books CASCADE;
DROP TABLE IF EXISTS bronze.users CASCADE;
DROP TABLE IF EXISTS bronze.education_levels CASCADE;
DROP TABLE IF EXISTS bronze.occupations CASCADE;

CREATE TABLE bronze.occupations (
    occupation_id INT,
    name VARCHAR(25)
);

CREATE TABLE bronze.education_levels (
    education_id INT,
    name VARCHAR(45)
);

CREATE TABLE bronze.users (
    user_id INT,
    first_name VARCHAR(45),
    last_name VARCHAR(45),
    age INT,
    gender VARCHAR(10),
    occupation_id INT,
    education_id INT
);

CREATE TABLE bronze.books (
    isbn VARCHAR(30),
    title VARCHAR(300),  
    author VARCHAR(255),
    release_year VARCHAR(10),
    publisher VARCHAR(255)
);

CREATE TABLE bronze.ratings (
    rating_id INT GENERATED ALWAYS AS IDENTITY,  -- v CSV nie je, generuje sa
    isbn VARCHAR(30),
    user_id INT,
    rating DOUBLE PRECISION,
    rated_at TIMESTAMP
);


\COPY bronze.occupations FROM 'data/occupations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.education_levels FROM 'data/education_levels.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.users FROM 'data/users.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\COPY bronze.books FROM 'data/books.csv' WITH (FORMAT csv, HEADER true, ENCODING 'WIN1252')
\COPY bronze.ratings (isbn, user_id, rating, rated_at) FROM 'data/ratings.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Kontrola počtu riadkov

SELECT 'occupations' AS table_name, COUNT(*) AS row_count FROM bronze.occupations
UNION ALL SELECT 'education_levels', COUNT(*) FROM bronze.education_levels
UNION ALL SELECT 'users', COUNT(*) FROM bronze.users
UNION ALL SELECT 'books', COUNT(*) FROM bronze.books
UNION ALL SELECT 'ratings', COUNT(*) FROM bronze.ratings;
