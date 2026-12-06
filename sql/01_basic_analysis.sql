
-- ==========================================
-- GLOBAL SUPERSTORE
-- BASIC SALES ANALYSIS
-- ==========================================

-- 1. Preview dataset
SELECT *
FROM sales
LIMIT 10;


-- 2. Total sales
SELECT
    SUM(Sales) AS Total_Sales
FROM sales;


-- 3. Total orders and customers
SELECT
    COUNT(DISTINCT "Order ID") AS Total_Orders,
    COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM sales;


-- 4. Sales by category
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Category
ORDER BY Total_Sales DESC;


-- 5. Sales by region
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 6. Sales by segment
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    AVG(Sales) AS Average_Sales
FROM sales
GROUP BY Segment
ORDER BY Total_Sales DESC;


-- 7. Top 10 products
SELECT
    "Product Name",
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;


-- 8. Top 10 customers
SELECT
    "Customer Name",
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;


-- 9. Sales by year
SELECT
    strftime('%Y', "Order Date") AS Order_Year,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Order_Year
ORDER BY Order_Year;


-- 10. Sales by sub-category
SELECT
    "Sub-Category",
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY "Sub-Category"
ORDER BY Total_Sales DESC;
