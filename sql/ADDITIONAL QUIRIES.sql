-- ========================================================
-- File: 05_additional_queries.sql
-- Purpose: Extra insights and analytical queries
-- ========================================================


-- 1. Sales by Region and Product
SELECT c.region, p.product_name,
       SUM(s.sales_amount) AS total_sales,
       SUM(s.quantity) AS total_quantity
FROM dbo.sales s
JOIN dbo.customers c ON s.customer_id = c.customer_id
JOIN dbo.products p ON s.product_id = p.product_id
GROUP BY c.region, p.product_name
ORDER BY c.region, total_sales DESC;

-- 2. Average Sales per Customer Segment
WITH customer_rfm AS (
    SELECT customer_id,
           DATEDIFF(DAY, MAX(order_date), GETDATE()) AS recency,
           COUNT(order_id) AS frequency,
           SUM(sales_amount) AS monetary
    FROM dbo.sales
    GROUP BY customer_id
)
, customer_segment AS (
    SELECT *,
           CASE WHEN recency <= 30 AND frequency >= 5 AND monetary >= 20000 THEN 'Champion'
                WHEN recency <= 60 AND frequency >= 3 THEN 'Loyal'
                ELSE 'Others'
           END AS segment
    FROM customer_rfm
)
SELECT segment,
       AVG(monetary) AS avg_monetary,
       AVG(frequency) AS avg_frequency,
       AVG(recency) AS avg_recency
FROM customer_segment
GROUP BY segment;

-- 3. Top Products per Region
WITH region_product_sales AS (
    SELECT c.region, p.product_name,
           SUM(s.sales_amount) AS total_sales
    FROM dbo.sales s
    JOIN dbo.customers c ON s.customer_id = c.customer_id
    JOIN dbo.products p ON s.product_id = p.product_id
    GROUP BY c.region, p.product_name
)
SELECT region, product_name, total_sales
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY region ORDER BY total_sales DESC) AS rn
    FROM region_product_sales
) t
WHERE rn <= 3
ORDER BY region, total_sales DESC;

-- 4. Sales Trend for Top Products
WITH product_sales AS (
    SELECT p.product_name, FORMAT(order_date,'yyyy-MM') AS sales_month,
           SUM(s.sales_amount) AS total_sales
    FROM dbo.sales s
    JOIN dbo.products p ON s.product_id = p.product_id
    GROUP BY p.product_name, FORMAT(order_date,'yyyy-MM')
)
SELECT * FROM product_sales
WHERE product_name IN (
    SELECT TOP 5 product_name
    FROM dbo.sales s
    JOIN dbo.products p ON s.product_id = p.product_id
    GROUP BY p.product_name
    ORDER BY SUM(s.sales_amount) DESC
)
ORDER BY product_name, sales_month;
