-- Top 10 Customers by Sales
SELECT
    `Customer Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;


-- Top 10 Customers by Profit
SELECT
    `Customer Name`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Profit DESC
LIMIT 10;


-- Orders per Customer
SELECT
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS Orders
FROM superstore
GROUP BY `Customer Name`
ORDER BY Orders DESC;


-- Customer Distribution by Segment
SELECT
    Segment,
    COUNT(DISTINCT `Customer ID`) AS Customers
FROM superstore
GROUP BY Segment;


-- Average Customer Spending
SELECT
    `Customer Name`,
    ROUND(AVG(Sales),2) AS Avg_Spending
FROM superstore
GROUP BY `Customer Name`
ORDER BY Avg_Spending DESC;