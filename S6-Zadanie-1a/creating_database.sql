-- creating database Movielens

CREATE DATABASE Movielens;

CREATE TABLE fact_ratings(
    id SERIAL PRIMARY KEY,
    user_id INT,
    movie_id INT,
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
    age INT NOT NULL,
    gender CHAR(1),
    zip_code VARCHAR(255),
    occupation_id INT,
    urerscol VARCHAR(45)
);

CREATE TABLE dim_tags(
    id SERIAL PRIMARY KEY,
    user_id INT,
    movie_id INT,
    tags VARCHAR(4000),
    created_at TIMESTAMP
);