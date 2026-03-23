-- DIMENSION TABLES

CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    day INT,
    month INT,
    year INT
);

CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    store_city VARCHAR(50) NOT NULL
);

CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL
);


-- FACT TABLE

CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY,
    date_id INT,
    store_id INT,
    product_id INT,
    units_sold INT,
    unit_price DECIMAL(10,2),
    total_sales DECIMAL(12,2),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);


-- INSERT INTO DIM_DATE (cleaned format YYYY-MM-DD)

INSERT INTO dim_date VALUES
(1, '2023-08-29', 29, 8, 2023),
(2, '2023-12-12', 12, 12, 2023),
(3, '2023-02-05', 5, 2, 2023),
(4, '2023-02-20', 20, 2, 2023),
(5, '2023-01-15', 15, 1, 2023);


-- INSERT INTO DIM_STORE

INSERT INTO dim_store VALUES
(1, 'Chennai Anna', 'Chennai'),
(2, 'Delhi South', 'Delhi'),
(3, 'Mumbai Central', 'Mumbai');


-- INSERT INTO DIM_PRODUCT (standardized category casing)

INSERT INTO dim_product VALUES
(1, 'Laptop', 'Electronics'),
(2, 'Smartphone', 'Electronics'),
(3, 'T-Shirt', 'Clothing'),
(4, 'Milk', 'Groceries'),
(5, 'Headphones', 'Electronics');


-- INSERT INTO FACT_SALES (cleaned + calculated total_sales)

INSERT INTO fact_sales VALUES
(1, 1, 1, 1, 3, 49262.78, 147788.34),
(2, 2, 1, 2, 11, 23226.12, 255487.32),
(3, 3, 1, 1, 20, 48703.39, 974067.80),
(4, 4, 2, 2, 14, 23226.12, 325165.68),
(5, 5, 1, 1, 10, 58851.01, 588510.10),
(6, 1, 3, 3, 5, 999.99, 4999.95),
(7, 2, 2, 4, 8, 60.00, 480.00),
(8, 3, 3, 5, 6, 1999.99, 11999.94),
(9, 4, 1, 2, 9, 30000.00, 270000.00),
(10, 5, 2, 1, 7, 55000.00, 385000.00);