-- ====================================================
-- ONLINE RETAIL DATA CLEANING AND EDA PROJECT
-- ====================================================

-- Task 1: Dataset Understanding

-- 1.1 Load the dataset
create table Retail(Invoice_No varchar(20), Stock_code varchar(20), Description varchar(300),
Quantity int, Invoice_Date timestamp, Unit_Price numeric(10,2), Customer_Id int,
Country varchar(50));

-- 1.2 Display the first few rows
select * from retail
limit 5;

-- 1.3 Identify number of rows and columns
select count(*) from retail;

select count(*) from information_schema.columns
where table_name = 'retail';

--1.4 -- Data types of all columns
select column_name, data_type from information_schema.columns
where table_name = 'retail'
order by ordinal_position;

--------------------------------------------------------------------------------------------
-- TASK 2: Data Cleaning

-- Found leading/trailing spaces in description
select * from retail
where description <> trim(description);

-- Verified the leading/trailing spaces records using

SELECT description,
       LENGTH(description) AS original_length,
       LENGTH(TRIM(description)) AS trimmed_length
FROM retail
WHERE description <> TRIM(description)
LIMIT 20;

-- Remove leading/trailing spaces in description column

UPDATE retail
SET description = TRIM(description)
WHERE description <> TRIM(description);

-- Validate the cleaned dataset without spaces
SELECT COUNT(*)
FROM retail
WHERE description <> TRIM(description);

-- Check exact duplicates
SELECT *,
       COUNT(*)
FROM retail
GROUP BY
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country
HAVING COUNT(*) > 1;

-- Check the true duplicate number of rows

SELECT SUM(cnt - 1) AS duplicate_rows
FROM (
    SELECT COUNT(*) AS cnt
    FROM retail
    GROUP BY
        invoice_no,
        stock_code,
        description,
        quantity,
        invoice_date,
        unit_price,
        customer_id,
        country
    HAVING COUNT(*) > 1
) d;

-- Preview duplicate rows before deletion

WITH duplicates AS (
    SELECT ctid,
           ROW_NUMBER() OVER (
               PARTITION BY
                   invoice_no,
                   stock_code,
                   description,
                   quantity,
                   invoice_date,
                   unit_price,
                   customer_id,
                   country
               ORDER BY ctid
           ) AS rn
    FROM retail
)
SELECT *
FROM duplicates
WHERE rn > 1;

-- Create a backup table first

CREATE TABLE retail_backup AS
SELECT * FROM retail;


-- Remove the exact duplicate rows

WITH duplicates AS (
    SELECT ctid,
           ROW_NUMBER() OVER (
               PARTITION BY
                   invoice_no,
                   stock_code,
                   description,
                   quantity,
                   invoice_date,
                   unit_price,
                   customer_id,
                   country
               ORDER BY ctid
           ) AS rn
    FROM retail
)
DELETE FROM retail
WHERE ctid IN (
    SELECT ctid
    FROM duplicates
    WHERE rn > 1
);

-- Validate the deletion
SELECT *,
       COUNT(*)
FROM retail
GROUP BY
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country
HAVING COUNT(*) > 1;

-- Validate duplicate removal by comparing row counts

SELECT COUNT(*) FROM retail_backup;

SELECT COUNT(*) FROM retail;

-- Missing values identified and retained after investigation

SELECT
    COUNT(*) FILTER (WHERE description IS NULL) AS missing_description,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id
FROM retail;

-----------------------------------------------------------------------------
-- TASK 3: Summary Statistics

-- For Quantity
SELECT
    ROUND(AVG(quantity),2) AS mean_quantity,
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY quantity) AS median_quantity,
    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity,
    ROUND(STDDEV(quantity),2) AS stddev_quantity
FROM retail;

-- For unit_price
SELECT
    ROUND(AVG(unit_price),2) AS mean_price,
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY unit_price) AS median_price,
    MIN(unit_price) AS min_price,
    MAX(unit_price) AS max_price,
    ROUND(STDDEV(unit_price),2) AS stddev_price
FROM retail;

-------------------------------------------------------------------------------------
-- TASK 4: EDA

--Top Selling Products
SELECT
    description,
    SUM(quantity) AS total_quantity_sold
FROM retail
WHERE quantity > 0
AND description IS NOT NULL
GROUP BY description
ORDER BY total_quantity_sold DESC
LIMIT 10;

--Highest Revenue Generating Countries
SELECT
    country,
    ROUND(SUM(quantity * unit_price),2) AS revenue
FROM retail
WHERE quantity > 0
GROUP BY country
ORDER BY revenue DESC;

--Monthly Sales Trends
SELECT
    DATE_TRUNC('month', invoice_date) AS month,
    ROUND(SUM(quantity * unit_price),2) AS monthly_revenue
FROM retail
WHERE quantity > 0
GROUP BY month
ORDER BY month;

--Most Purchased Products
SELECT
    description,
    COUNT(*) AS purchase_frequency
FROM retail
WHERE quantity > 0
AND description IS NOT NULL
GROUP BY description
ORDER BY purchase_frequency DESC
LIMIT 10;

--Customer Purchasing Behavior
SELECT
    customer_id,
    ROUND(SUM(quantity * unit_price),2) AS total_spent
FROM retail
WHERE customer_id IS NOT NULL
AND quantity > 0
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

--------------------------------------------------------------------------------
-- TASK 5: Visualization

--Top Selling Products

create view top_selling_products as
SELECT
    description,
    SUM(quantity) AS total_quantity_sold
FROM retail
WHERE quantity > 0
AND description IS NOT NULL
GROUP BY description
ORDER BY total_quantity_sold DESC
LIMIT 10;

--Highest Revenue Generating Countries

create view revenue_generating_countries as
SELECT
    country,
    ROUND(SUM(quantity * unit_price),2) AS revenue
FROM retail
WHERE quantity > 0
GROUP BY country
ORDER BY revenue DESC;

--Monthly Sales Trends

create view monthly_sales_trends as
SELECT
    DATE_TRUNC('month', invoice_date) AS month,
    ROUND(SUM(quantity * unit_price),2) AS monthly_revenue
FROM retail
WHERE quantity > 0
GROUP BY month
ORDER BY month;

--Most Purchased Products

create view most_purchased_products as
SELECT
    description,
    COUNT(*) AS purchase_frequency
FROM retail
WHERE quantity > 0
AND description IS NOT NULL
GROUP BY description
ORDER BY purchase_frequency DESC
LIMIT 10;

--Customer Purchasing Behavior

create view customer_purchasing_behavior as
SELECT
    customer_id,
    ROUND(SUM(quantity * unit_price),2) AS total_spent
FROM retail
WHERE customer_id IS NOT NULL
AND quantity > 0
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

