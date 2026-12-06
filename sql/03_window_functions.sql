
-- =====================================================
-- GLOBAL SUPERSTORE
-- WINDOW FUNCTIONS ANALYSIS
-- Database: SQLite
-- =====================================================


-- 1. ROW_NUMBER()
-- Rank products by sales within each category

WITH product_sales AS (
    SELECT
        Category,
        "Product Name",
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY Category, "Product Name"
)
SELECT
    Category,
    "Product Name",
    Total_Sales,
    ROW_NUMBER() OVER (
        PARTITION BY Category
        ORDER BY Total_Sales DESC
    ) AS Row_Number
FROM product_sales
ORDER BY Category, Row_Number;


-- 2. RANK()
-- Rank customers by their total sales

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
    Total_Sales,
    RANK() OVER (
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank
FROM customer_sales
ORDER BY Sales_Rank
LIMIT 20;


-- 3. DENSE_RANK()
-- Rank categories within each region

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
    Total_Sales,
    DENSE_RANK() OVER (
        PARTITION BY Region
        ORDER BY Total_Sales DESC
    ) AS Category_Rank
FROM regional_sales
ORDER BY Region, Category_Rank;


-- 4. LAG()
-- Compare monthly sales with the previous month

WITH monthly_sales AS (
    SELECT
        strftime('%Y-%m', "Order Date") AS Sales_Month,
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY strftime('%Y-%m', "Order Date")
)
SELECT
    Sales_Month,
    Total_Sales,
    LAG(Total_Sales) OVER (
        ORDER BY Sales_Month
    ) AS Previous_Month_Sales
FROM monthly_sales
ORDER BY Sales_Month;


-- 5. LEAD()
-- Compare monthly sales with the next month

WITH monthly_sales AS (
    SELECT
        strftime('%Y-%m', "Order Date") AS Sales_Month,
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY strftime('%Y-%m', "Order Date")
)
SELECT
    Sales_Month,
    Total_Sales,
    LEAD(Total_Sales) OVER (
        ORDER BY Sales_Month
    ) AS Next_Month_Sales
FROM monthly_sales
ORDER BY Sales_Month;


-- 6. RUNNING TOTAL
-- Calculate cumulative sales over time

WITH monthly_sales AS (
    SELECT
        strftime('%Y-%m', "Order Date") AS Sales_Month,
        SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY strftime('%Y-%m', "Order Date")
)
SELECT
    Sales_Month,
    Total_Sales,
    SUM(Total_Sales) OVER (
        ORDER BY Sales_Month
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Running_Total
FROM monthly_sales
ORDER BY Sales_Month;

