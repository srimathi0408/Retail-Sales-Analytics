CREATE VIEW Sales_By_Category AS
SELECT
Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category;


CREATE VIEW Sales_By_Region AS
SELECT
Region,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region;


CREATE VIEW Top_Customers AS
SELECT
`Customer Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`;