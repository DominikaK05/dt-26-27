CREATE DATABASE movielens_star;
USE movielens_star;

CREATE TABLE dim_date (
    dateID INT PRIMARY KEY,
    full_date DATE,
    day INT,
    month INT,
    month_name VARCHAR(15),
    quarter INT,
    year INT
);

CREATE TABLE dim_user (
    userID INT PRIMARY KEY,
    age INT,
    gender CHAR(1),
    zip_code VARCHAR(255),
    age_group VARCHAR(45),
    occupation_name VARCHAR(255)
);

CREATE TABLE dim_movie (
    movieID INT PRIMARY KEY,
    title VARCHAR(255),
    release_year INT,
    genres VARCHAR(500)
);

CREATE TABLE dim_tag (
    tagID INT PRIMARY KEY,
    tag_text VARCHAR(400)
);

CREATE TABLE fact_ratings (
    ratingsID INT PRIMARY KEY,
    userID INT,
    dateID INT,
    movieID INT,
    tagID INT,
    rating DECIMAL(3,1),
    CONSTRAINT fk_ratings_user FOREIGN KEY (userID) REFERENCES dim_user(userID),
    CONSTRAINT fk_ratings_date FOREIGN KEY (dateID) REFERENCES dim_date(dateID),
    CONSTRAINT fk_ratings_movie FOREIGN KEY (movieID) REFERENCES dim_movie(movieID),
    CONSTRAINT fk_ratings_tag FOREIGN KEY (tagID) REFERENCES dim_tag(tagID)
);