CREATE DATABASE chinook;

CREATE TABLE dim_date
(
    date_id INT NOT NULL,
    full_date DATE NOT NULL,
    day_of_month INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    month_number INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    quarter_number INT NOT NULL,
    year_number INT NOT NULL,
    CONSTRAINT dim_date_pkey PRIMARY KEY (date_id),
    CONSTRAINT dim_date_full_date_key UNIQUE (full_date)
);

CREATE TABLE dim_customer
(
    customer_id INT NOT NULL,
    first_name VARCHAR(40) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    company VARCHAR(80),
    address VARCHAR(70),
    city VARCHAR(40),
    state VARCHAR(40),
    country VARCHAR(40),
    postal_code VARCHAR(10),
    phone VARCHAR(24),
    fax VARCHAR(24),
    email VARCHAR(60) NOT NULL,
    support_rep_id INT,
    support_rep_first_name VARCHAR(20),
    support_rep_last_name VARCHAR(20),
    support_rep_title VARCHAR(30),
    CONSTRAINT dim_customer_pkey PRIMARY KEY (customer_id)
);

CREATE TABLE dim_track
(
    track_id INT NOT NULL,
    track_name VARCHAR(200) NOT NULL,
    composer VARCHAR(220),
    milliseconds INT NOT NULL,
    bytes INT,
    list_unit_price NUMERIC(10,2) NOT NULL,
    album_id INT,
    album_title VARCHAR(160),
    artist_id INT,
    artist_name VARCHAR(120),
    genre_id INT,
    genre_name VARCHAR(120),
    media_type_id INT NOT NULL,
    media_type_name VARCHAR(120),
    CONSTRAINT dim_track_pkey PRIMARY KEY (track_id)
);

CREATE TABLE fact_sales
(
    invoice_line_id INT NOT NULL,
    invoice_id INT NOT NULL,
    date_id INT NOT NULL,
    customer_id INT NOT NULL,
    track_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    line_total NUMERIC(10,2) NOT NULL,
    CONSTRAINT fact_sales_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT fact_sales_date_id_fkey
        FOREIGN KEY (date_id) REFERENCES dim_date (date_id),
    CONSTRAINT fact_sales_customer_id_fkey
        FOREIGN KEY (customer_id) REFERENCES dim_customer (customer_id),
    CONSTRAINT fact_sales_track_id_fkey
        FOREIGN KEY (track_id) REFERENCES dim_track (track_id)
);

CREATE INDEX fact_sales_date_id_idx ON fact_sales (date_id);
CREATE INDEX fact_sales_customer_id_idx ON fact_sales (customer_id);
CREATE INDEX fact_sales_track_id_idx ON fact_sales (track_id);
CREATE INDEX fact_sales_invoice_id_idx ON fact_sales (invoice_id);
