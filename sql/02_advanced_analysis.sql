
-- =====================================================
-- GLOBAL SUPERSTORE
-- ADVANCED SQL ANALYSIS
-- Database: SQLite
-- =====================================================


-- 1. INNER JOIN: Orders and Customers
-- Combine order information with customer details

SELECT
    orders."Order ID",
    customers."Customer Name",
    customers.Segment,
    orders.Category,
    orders.Sales
FROM orders
INNER JOIN customers
    ON orders."Customer ID" = customers."Customer ID"
LIMIT 20;


-- 2. LEFT JOIN: Orders and Customers
-- Retrieve all orders, including unmatched customers

SELECT
    orders."Order ID",
    customers."Customer Name",
    orders.Sales
FROM orders
LEFT JOIN customers
    ON orders."Customer ID" = customers."Customer ID"
LIMIT 20;


-- 3. JOIN + GROUP BY: Sales by Segment
-- Calculate total sales and orders for each segment

SELECT
    customers.Segment,
    SUM(orders.Sales) AS Total_Sales,
    COUNT(DISTINCT orders."Order ID") AS Total_Orders
FROM orders
INNER JOIN customers
    ON orders."Customer ID" = customers."Customer ID"
GROUP BY customers.Segment
ORDER BY Total_Sales DESC;


-- 4. SUBQUERY: Sales Above Average
-- Find sales records exceeding average sales

SELECT
    "Order ID",
    "Product Name",
    Sales
FROM sales
WHERE Sales > (
    SELECT AVG(Sales)
    FROM sales
)
ORDER BY Sales DESC
LIMIT 20;


-- 5. SUBQUERY: Highest Sales by Category
-- Find the highest individual sales record in each category

SELECT
    Category,
    "Product Name",
    Sales
FROM sales AS s1
WHERE Sales = (
    SELECT MAX(Sales)
    FROM sales AS s2
    WHERE s2.Category = s1.Category
)
ORDER BY Category;


-- 6. CTE: Top 10 Customers
-- Calculate and rank customers by total sales

WITH customer_sales AS (
    SELECT
        "Customer ID",
        "Customer Name",
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY "Customer ID", "Customer Name"
)
SELECT
    "Customer ID",
    "Customer Name",
    Total_Sales
FROM customer_sales
ORDER BY Total_Sales DESC
LIMIT 10;


-- 7. CTE: Category Sales Above Average
-- Identify categories with above-average total sales

WITH category_sales AS (
    SELECT
        Category,
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY Category
)
SELECT
    Category,
    Total_Sales
FROM category_sales
WHERE Total_Sales > (
    SELECT AVG(Total_Sales)
    FROM category_sales
)
ORDER BY Total_Sales DESC;


-- 8. CTE: Regional Category Performance
-- Analyze category sales across regions

WITH regional_sales AS (
    SELECT
        Region,
        Category,
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY Region, Category
)
SELECT
    Region,
    Category,
    Total_Sales
FROM regional_sales
ORDER BY Region, Total_Sales DESC;
