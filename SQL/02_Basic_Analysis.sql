-- Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore;

-- Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore;

-- Profit Margin
SELECT ROUND(SUM(Profit)/SUM(Sales)*100,2) AS Profit_Margin
FROM superstore;

-- Total Orders
SELECT COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore;

-- Total Customers
SELECT COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM superstore;

-- Average Order Value
SELECT ROUND(SUM(Sales)/COUNT(DISTINCT `Order ID`),2) AS Average_Order_Value
FROM superstore;

-- Total Quantity Sold
SELECT SUM(Quantity) AS Total_Quantity
FROM superstore;