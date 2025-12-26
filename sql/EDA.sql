-- ========================================================
-- File: 03_eda.sql
-- Purpose: Explore sales, customers, and products data
-- ========================================================


-- 1. Overview of tables
SELECT COUNT(*) AS total_customers FROM dbo.customers;
SELECT COUNT(*) AS total_products FROM dbo.products;
SELECT COUNT(*) AS total_sales FROM dbo.sales;

-- 2. Check missing or null values
SELECT COUNT(*) AS null_customers FROM dbo.customers WHERE customer_name IS NULL;
SELECT COUNT(*) AS null_products FROM dbo.products WHERE product_name IS NULL;
SELECT COUNT(*) AS null_sales_amount FROM dbo.sales WHERE sales_amount IS NULL;

-- 3. Sales summary
SELECT 
    MIN(sales_amount) AS min_sales,
    MAX(sales_amount) AS max_sales,
    AVG(sales_amount) AS avg_sales,
    SUM(sales_amount) AS total_sales
FROM dbo.sales;

-- 4. Quantity summary
SELECT 
    MIN(quantity) AS min_qty,
    MAX(quantity) AS max_qty,
    AVG(quantity) AS avg_qty,
    SUM(quantity) AS total_quantity
FROM dbo.sales;

-- 5. Sales by Region
SELECT c.region, SUM(s.sales_amount) AS total_sales, SUM(s.quantity) AS total_quantity
FROM dbo.sales s
JOIN dbo.customers c ON s.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_sales DESC;

-- 6. Top 10 Products by Sales
SELECT TOP 10 p.product_name, SUM(s.sales_amount) AS total_sales, SUM(s.quantity) AS total_quantity
FROM dbo.sales s
JOIN dbo.products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- 7. Top 10 Customers by Sales
SELECT TOP 10 c.customer_name, SUM(s.sales_amount) AS total_sales, SUM(s.quantity) AS total_quantity
FROM dbo.sales s
JOIN dbo.customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC;

-- 8. Monthly Sales Trend
SELECT FORMAT(order_date,'yyyy-MM') AS sales_month,
       SUM(sales_amount) AS total_sales,
       SUM(quantity) AS total_quantity
FROM dbo.sales
GROUP BY FORMAT(order_date,'yyyy-MM')
ORDER BY sales_month;
