-- Rank Products by Sales
SELECT
`Product Name`,
SUM(Sales) AS Sales,
RANK() OVER(ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM superstore
GROUP BY `Product Name`;


-- Dense Rank Customers
SELECT
`Customer Name`,
SUM(Sales) AS Sales,
DENSE_RANK() OVER(ORDER BY SUM(Sales) DESC) AS Dense_Rank
FROM superstore
GROUP BY `Customer Name`;


-- Row Number
SELECT
`Product Name`,
Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) AS Row_Num
FROM superstore;


-- Running Total Sales
SELECT
`Order Date`,
Sales,
SUM(Sales) OVER(ORDER BY `Order Date`) AS Running_Total
FROM superstore;