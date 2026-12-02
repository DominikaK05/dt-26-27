CREATE DATABASE pagila_1d;
USE pagila_1d;

CREATE TABLE sdim_days (
    dayID INT PRIMARY KEY,
    day_name VARCHAR(15)
);

CREATE TABLE sdim_months (
    monthID INT PRIMARY KEY,
    month_name VARCHAR(15)
);

CREATE TABLE sdim_hours (
    hourID INT PRIMARY KEY,
    hour INT,
    hour_12 INT
);

CREATE TABLE dim_date (
    dateID INT PRIMARY KEY,
    year INT,
    dayID INT,
    monthID INT,
    hourID INT,
    FOREIGN KEY (dayID) REFERENCES sdim_days(dayID),
    FOREIGN KEY (monthID) REFERENCES sdim_months(monthID),
    FOREIGN KEY (hourID) REFERENCES sdim_hours(hourID)
);

CREATE TABLE customer_sdim_country (
    countryID INT PRIMARY KEY,
    country_name VARCHAR(45)
);

CREATE TABLE customer_sdim_city (
    cityID INT PRIMARY KEY,
    city_name VARCHAR(35)
);

CREATE TABLE customer_sdim_address (
    addressID INT PRIMARY KEY,
    address VARCHAR(255),
    postal_code INT
);

CREATE TABLE dim_customers (
    customerID INT PRIMARY KEY,
    customer_name VARCHAR(25),
    customer_surname VARCHAR(25),
    email VARCHAR(45),
    addressID INT,
    cityID INT,
    countryID INT,
    FOREIGN KEY (addressID) REFERENCES customer_sdim_address(addressID),
    FOREIGN KEY (cityID) REFERENCES customer_sdim_city(cityID),
    FOREIGN KEY (countryID) REFERENCES customer_sdim_country(countryID)
);

CREATE TABLE staff_sdim_country (
    countryID INT PRIMARY KEY,
    country_name VARCHAR(45)
);

CREATE TABLE staff_sdim_city (
    cityID INT PRIMARY KEY,
    city_name VARCHAR(35)
);

CREATE TABLE staff_sdim_address (
    addressID INT PRIMARY KEY,
    address VARCHAR(255),
    postal_code INT
);

CREATE TABLE dim_staff (
    staffID INT PRIMARY KEY,
    first_name VARCHAR(25),
    last_name VARCHAR(25),
    email VARCHAR(45),
    addressID INT,
    cityID INT,
    countryID INT,
    FOREIGN KEY (addressID) REFERENCES staff_sdim_address(addressID),
    FOREIGN KEY (cityID) REFERENCES staff_sdim_city(cityID),
    FOREIGN KEY (countryID) REFERENCES staff_sdim_country(countryID)
);

CREATE TABLE store_sdim_country (
    countryID INT PRIMARY KEY,
    country_name VARCHAR(45)
);

CREATE TABLE store_sdim_city (
    cityID INT PRIMARY KEY,
    city_name VARCHAR(35)
);

CREATE TABLE store_sdim_address (
    addressID INT PRIMARY KEY,
    address VARCHAR(255),
    postal_code INT
);

CREATE TABLE dim_store (
    storeID INT PRIMARY KEY,
    addressID INT,
    cityID INT,
    countryID INT,
    FOREIGN KEY (addressID) REFERENCES store_sdim_address(addressID),
    FOREIGN KEY (cityID) REFERENCES store_sdim_city(cityID),
    FOREIGN KEY (countryID) REFERENCES store_sdim_country(countryID)
);

CREATE TABLE sdim_language (
    languageID INT PRIMARY KEY,
    language_name VARCHAR(20)
);

CREATE TABLE sdim_category (
    categoryID INT PRIMARY KEY,
    category_name VARCHAR(45)
);

CREATE TABLE sdim_actor (
    actorID INT PRIMARY KEY,
    first_name VARCHAR(25),
    last_name VARCHAR(25),
    birthdate DATE
);

CREATE TABLE dim_films (
    filmID INT PRIMARY KEY,
    title VARCHAR(105),
    description VARCHAR(255),
    release_year INT,
    rental_duration INT,
    rental_rate DECIMAL(5,2),
    length INT,
    replacement_cost DECIMAL(10,2),
    rating INT,
    categoryID INT,
    languageID INT,
    FOREIGN KEY (categoryID) REFERENCES sdim_category(categoryID),
    FOREIGN KEY (languageID) REFERENCES sdim_language(languageID)
);

CREATE TABLE bridge_film_actor (
    actorID INT,
    filmID INT,
    PRIMARY KEY (actorID, filmID),
    FOREIGN KEY (actorID) REFERENCES sdim_actor(actorID),
    FOREIGN KEY (filmID) REFERENCES dim_films(filmID)
);

CREATE TABLE fact_rentals (
    rentalID INT PRIMARY KEY,
    rental_duration INT,
    dateID INT,
    customerID INT,
    staffID INT,
    storeID INT,
    filmID INT,
    FOREIGN KEY (dateID) REFERENCES dim_date(dateID),
    FOREIGN KEY (customerID) REFERENCES dim_customers(customerID),
    FOREIGN KEY (staffID) REFERENCES dim_staff(staffID),
    FOREIGN KEY (storeID) REFERENCES dim_store(storeID),
    FOREIGN KEY (filmID) REFERENCES dim_films(filmID)
);