-- =========================
-- DIMENSION TABLES
-- =========================

CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE,
    month INT,
    year INT
);

CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- =========================
-- FACT TABLE
-- =========================

CREATE TABLE fact_sales (
    sale_id INT PRIMARY KEY,
    date_id INT,
    store_id INT,
    product_id INT,
    quantity INT,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- =========================
-- INSERT CLEANED DATA
-- =========================

-- dim_date
INSERT INTO dim_date VALUES
(1, '2024-01-01', 1, 2024),
(2, '2024-02-01', 2, 2024),
(3, '2024-03-01', 3, 2024);

-- dim_store
INSERT INTO dim_store VALUES
(1, 'Store A', 'Chennai'),
(2, 'Store B', 'Mumbai'),
(3, 'Store C', 'Delhi');

-- dim_product (cleaned category casing)
INSERT INTO dim_product VALUES
(1, 'Laptop', 'Electronics'),
(2, 'T-Shirt', 'Clothing'),
(3, 'Rice Bag', 'Groceries');

-- fact_sales (at least 10 rows)
INSERT INTO fact_sales VALUES
(1, 1, 1, 1, 2, 100000),
(2, 1, 2, 2, 5, 4000),
(3, 1, 3, 3, 10, 6000),
(4, 2, 1, 1, 1, 50000),
(5, 2, 2, 2, 3, 2400),
(6, 2, 3, 3, 8, 4800),
(7, 3, 1, 1, 2, 100000),
(8, 3, 2, 2, 4, 3200),
(9, 3, 3, 3, 12, 7200),
(10, 3, 1, 2, 6, 4800);