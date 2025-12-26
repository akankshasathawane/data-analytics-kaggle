-- ========================================================
-- File: 04_kpi.sql
-- Purpose: Compute KPIs for Sales Insights Dashboard
-- ========================================================
A
-- 1. Total Sales
SELECT SUM(sales_amount) AS total_sales, SUM(quantity) AS total_quantity
FROM dbo.sales;

-- 2. Average Order Value (AOV)
SELECT AVG(sales_amount) AS avg_order_value
FROM dbo.sales;

-- 3. Sales by Customer
SELECT c.customer_id, c.customer_name,
       SUM(s.sales_amount) AS total_sales,
       COUNT(s.order_id) AS order_count,
       SUM(s.quantity) AS total_quantity
FROM dbo.sales s
JOIN dbo.customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC;

-- 4. Sales by Product
SELECT p.product_id, p.product_name,
       SUM(s.sales_amount) AS total_sales,
       COUNT(s.order_id) AS order_count,
       SUM(s.quantity) AS total_quantity
FROM dbo.sales s
JOIN dbo.products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sales DESC;

-- 5. Monthly Sales KPIs
SELECT FORMAT(order_date,'yyyy-MM') AS sales_month,
       SUM(sales_amount) AS total_sales,
       AVG(sales_amount) AS avg_sales,
       SUM(quantity) AS total_quantity
FROM dbo.sales
GROUP BY FORMAT(order_date,'yyyy-MM')
ORDER BY sales_month;

-- 6. Customer Segmentation (RFM Example)
WITH customer_rfm AS (
    SELECT customer_id,
           DATEDIFF(DAY, MAX(order_date), GETDATE()) AS recency,
           COUNT(order_id) AS frequency,
           SUM(sales_amount) AS monetary
    FROM dbo.sales
    GROUP BY customer_id
)
SELECT *,
       CASE WHEN recency <= 30 THEN 5
            WHEN recency <= 60 THEN 4
            WHEN recency <= 90 THEN 3
            WHEN recency <= 120 THEN 2
            ELSE 1
       END AS R_Score,
       CASE WHEN frequency >= 10 THEN 5
            WHEN frequency >= 7 THEN 4
            WHEN frequency >= 5 THEN 3
            WHEN frequency >= 3 THEN 2
            ELSE 1
       END AS F_Score,
       CASE WHEN monetary >= 50000 THEN 5
            WHEN monetary >= 30000 THEN 4
            WHEN monetary >= 20000 THEN 3
            WHEN monetary >= 10000 THEN 2
            ELSE 1
       END AS M_Score,
       CASE WHEN recency <= 30 AND frequency >= 5 AND monetary >= 20000 THEN 'Champion'
            ELSE 'Others'
       END AS Customer_Segment
FROM customer_rfm;
