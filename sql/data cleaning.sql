-- =========================================================
-- Purpose : Clean RAW data and create final tables
-- Project : Sales Insights Dashboard
-- Database: SalesInsightsDB
-- =========================================================

USE SalesInsightsDB;
GO

-- =========================
-- 1. CLEAN CUSTOMERS TABLE
-- =========================

-- Remove duplicate customers (keep the first occurrence)
WITH customer_cte AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY customer_id
           ) AS rn
    FROM dbo.customers_raw
)
SELECT
    customer_id,
    customer_name,
    region
INTO dbo.customers
FROM customer_cte
WHERE rn = 1;

-- Add Primary Key
ALTER TABLE dbo.customers
ADD CONSTRAINT pk_customers PRIMARY KEY (customer_id);


-- =========================
-- 2. CLEAN PRODUCTS TABLE
-- =========================

-- Remove duplicate products
WITH product_cte AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY product_id
               ORDER BY product_id
           ) AS rn
    FROM dbo.products_raw
)
SELECT
    product_id,
    product_name,
    category
INTO dbo.products
FROM product_cte
WHERE rn = 1;

-- Add Primary Key
ALTER TABLE dbo.products
ADD CONSTRAINT pk_products PRIMARY KEY (product_id);


-- =========================
-- 3. CLEAN SALES TABLE
-- =========================

-- Remove:
--  - NULL sales
--  - Duplicate orders
--  - Invalid customer_id
--  - Invalid product_id
-- Fix:
--  - Negative sales values

WITH sales_cte AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY order_id
               ORDER BY order_date
           ) AS rn
    FROM dbo.sales_raw
)
SELECT
    order_id,
    order_date,
    customer_id,
    product_id,
    ABS(sales_amount) AS sales_amount,
    quantity
INTO dbo.sales
FROM sales_cte
WHERE rn = 1
  AND sales_amount IS NOT NULL
  AND customer_id IN (SELECT customer_id FROM dbo.customers)
  AND product_id IN (SELECT product_id FROM dbo.products);

-- Add Primary Key
ALTER TABLE dbo.sales
ADD CONSTRAINT pk_sales PRIMARY KEY (order_id);

-- Add Foreign Keys
ALTER TABLE dbo.sales
ADD CONSTRAINT fk_sales_customer
FOREIGN KEY (customer_id) REFERENCES dbo.customers(customer_id);

ALTER TABLE dbo.sales
ADD CONSTRAINT fk_sales_product
FOREIGN KEY (product_id) REFERENCES dbo.products(product_id);


-- =========================
-- 4. DATA VALIDATION CHECKS
-- =========================

-- Check record counts
SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM dbo.customers
UNION ALL
SELECT 'products', COUNT(*) FROM dbo.products
UNION ALL
SELECT 'sales', COUNT(*) FROM dbo.sales;

-- Check for negative or NULL sales (should return 0 rows)
SELECT *
FROM dbo.sales
WHERE sales_amount <= 0 OR sales_amount IS NULL;
