
-- ==========================================
-- GLOBAL SUPERSTORE
-- ADVANCED SQL ANALYSIS
-- ==========================================


-- 1. INNER JOIN: Orders and Customers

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

SELECT
    orders."Order ID",
    customers."Customer Name",
    orders.Sales
FROM orders
LEFT JOIN customers
    ON orders."Customer ID" = customers."Customer ID";


-- 3. JOIN + GROUP BY: Sales by Segment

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

SELECT
    Category,
    "Product Name",
    Sales
FROM sales AS s1
WHERE Sales = (
    SELECT MAX(Sales)
    FROM sales AS s2
    WHERE s2.Category = s1.Category
);


-- 6. CTE: Top 10 Customers

WITH customer_sales AS (
    SELECT
        "Customer ID",
        "Customer Name",
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY "Customer ID", "Customer Name"
)

SELECT *
FROM customer_sales
ORDER BY Total_Sales DESC
LIMIT 10;


-- 7. CTE: Category Sales Above Average

WITH category_sales AS (
    SELECT
        Category,
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY Category
)

SELECT *
FROM category_sales
WHERE Total_Sales > (
    SELECT AVG(Total_Sales)
    FROM category_sales
)
ORDER BY Total_Sales DESC;


-- 8. CTE: Regional Category Performance

WITH regional_sales AS (
    SELECT
        Region,
        Category,
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY Region, Category
)

SELECT *
FROM regional_sales
ORDER BY Region, Total_Sales DESC;
