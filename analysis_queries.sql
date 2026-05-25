-- Sales Analytics Dashboard SQL Queries
-- Author: Aditya Singh

USE superstore_db;

-- 1. Total Sales
SELECT ROUND(SUM(sales), 2) AS Total_Sales FROM superstore;

-- 2. Total Profit
SELECT ROUND(SUM(profit), 2) AS Total_Profit FROM superstore;

-- 3. Total Orders
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM superstore;

-- 4. Top 5 Products
SELECT product_name, ROUND(SUM(sales),2) AS Revenue
FROM superstore GROUP BY product_name
ORDER BY Revenue DESC LIMIT 5;

-- 5. Region-wise Profit
SELECT region, ROUND(SUM(profit),2) AS Total_Profit
FROM superstore GROUP BY region ORDER BY Total_Profit DESC;

-- 6. Category-wise Sales
SELECT category, ROUND(SUM(sales),2) AS Total_Sales
FROM superstore GROUP BY category ORDER BY Total_Sales DESC;

-- 7. Monthly Trend
SELECT YEAR(order_date) AS Year, MONTH(order_date) AS Month,
ROUND(SUM(sales),2) AS Monthly_Sales
FROM superstore GROUP BY Year, Month ORDER BY Year, Month;
