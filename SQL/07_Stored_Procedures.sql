DELIMITER //

CREATE PROCEDURE GetSalesByCategory()
BEGIN
SELECT
Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category;
END //

DELIMITER ;
CALL GetSalesByCategory();

DELIMITER //

CREATE PROCEDURE GetTopCustomers()
BEGIN
SELECT
`Customer Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;
END //

DELIMITER ;
CALL GetTopCustomers();