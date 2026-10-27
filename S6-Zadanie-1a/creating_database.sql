-- creating database Movielens

CREATE DATABASE Movielens;

CREATE TABLE fact_ratings(
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES dim_users(id),
    movie_id INT REFERENCES dim_movies(id),
    rating INT,
    rated_at TIMESTAMP
);

CREATE TABLE dim_movies(
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    release_year CHAR(4)
);

CREATE TABLE dim_users(
    id SERIAL PRIMARY KEY,
    age INT REFERENCES dim_age_groups(id),
    gender CHAR(1),
    zip_code VARCHAR(255),
    occupation_id INT REFERENCES dim_occupations(id),
    urerscol VARCHAR(45)
);

CREATE TABLE dim_tags(
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES dim_users(id),
    movie_id INT REFERENCES dim_movies(id),
    tags VARCHAR(4000),
    created_at TIMESTAMP
);

----- OSTATNE TABULKY (pomocné dimenzie) ----

CREATE TABLE dim_age_groups (
    id SERIAL PRIMARY KEY,
    name VARCHAR(45)
);

CREATE TABLE dim_occupations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE bridge_movies_genres (
    id SERIAL PRIMARY KEY,
    movie_id INT REFERENCES dim_movies(id),
    genre_id INT REFERENCES dim_genres(id)
);

CREATE TABLE dim_genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255)
);
