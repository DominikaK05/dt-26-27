-- database pagiila creation DDL snow-flake schema

CREATE DATABASE pagila;

CREATE TABLE dim_country (
    country_key INT PRIMARY KEY,
    country_name VARCHAR(50) NOT NULL
);

CREATE TABLE dim_city (
    city_key INT PRIMARY KEY,
    city_name VARCHAR(50) NOT NULL,
    country_key INT NOT NULL REFERENCES dim_country(country_key)
);

CREATE TABLE dim_address (
    address_key INT PRIMARY KEY,
    address_line VARCHAR(50) NOT NULL,
    address_line_2 VARCHAR(50),
    district VARCHAR(50),
    postal_code VARCHAR(10),
    phone VARCHAR(20),
    city_key INT NOT NULL REFERENCES dim_city(city_key)
);

CREATE TABLE dim_store (
    store_key INT PRIMARY KEY,
    address_key INT NOT NULL REFERENCES dim_address(address_key)
);

CREATE TABLE dim_staff (
    staff_key INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(50),
    active BOOLEAN NOT NULL,
    username VARCHAR(16) NOT NULL,
    store_key INT NOT NULL REFERENCES dim_store(store_key),
    address_key INT NOT NULL REFERENCES dim_address(address_key)
);

CREATE TABLE dim_customer (
    customer_key INT PRIMARY KEY,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    email VARCHAR(50),
    active BOOLEAN NOT NULL,
    created_date DATE,
    store_key INT NOT NULL REFERENCES dim_store(store_key),
    address_key INT NOT NULL REFERENCES dim_address(address_key)
);

CREATE TABLE dim_language (
    language_key INT PRIMARY KEY,
    language_name VARCHAR(20) NOT NULL
);

CREATE TABLE dim_category (
    category_key INT PRIMARY KEY,
    category_name VARCHAR(25) NOT NULL
);

CREATE TABLE dim_film (
    film_key INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INT,
    rental_duration INT,
    rental_rate NUMERIC(4, 2) NOT NULL,
    film_length INT,
    rating VARCHAR(10),
    language_key INT NOT NULL REFERENCES dim_language(language_key)
);

CREATE TABLE bridge_film_category (
    film_key INT NOT NULL REFERENCES dim_film(film_key),
    category_key INT NOT NULL REFERENCES dim_category(category_key),
    allocation_percent NUMERIC(7, 6) NOT NULL CHECK (allocation_percent > 0 AND allocation_percent <= 1),
    PRIMARY KEY (film_key, category_key)
);

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    calendar_date DATE NOT NULL UNIQUE,
    day_of_month INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    week_of_year INT NOT NULL,
    month_number INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    quarter_number INT NOT NULL,
    year_number INT NOT NULL
);

CREATE TABLE dim_time (
    time_key INT PRIMARY KEY,
    time_of_day TIME NOT NULL UNIQUE,
    hour_number INT NOT NULL,
    minute_number INT NOT NULL,
    second_number INT NOT NULL
);

CREATE TABLE fact_rental (
    rental_fact_key INT PRIMARY KEY,
    customer_key INT NOT NULL REFERENCES dim_customer(customer_key),
    film_key INT NOT NULL REFERENCES dim_film(film_key),
    staff_key INT NOT NULL REFERENCES dim_staff(staff_key),
    store_key INT NOT NULL REFERENCES dim_store(store_key),
    rental_date_key INT NOT NULL REFERENCES dim_date(date_key),
    rental_time_key INT NOT NULL REFERENCES dim_time(time_key),
    return_date_key INT REFERENCES dim_date(date_key),
    return_time_key INT REFERENCES dim_time(time_key),
    rental_amount NUMERIC(5, 2) NOT NULL CHECK (rental_amount >= 0),
    rental_count INT NOT NULL DEFAULT 1 CHECK (rental_count = 1),
    rental_duration_days INT CHECK (rental_duration_days >= 0)
);
