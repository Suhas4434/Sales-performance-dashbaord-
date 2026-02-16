create database SalesDB;
go

use SalesDB;
go


-- total sales 

SELECT 
    SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales;

-- Total Quantity Sold
SELECT 
    SUM(Quantity_Sold) AS Total_Quantity_Sold
FROM dbo.sales;

-- Total Discount
SELECT 
    SUM(Discount) AS Total_Discount
FROM dbo.sales;

-- Average Sales
SELECT 
    AVG(Sales_Amount) AS Avg_Sales_Amount
FROM dbo.sales;

-- Sales by Region
SELECT 
    Region,
    SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Sales by Product Category
SELECT 
    Product_Category,
    SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales
GROUP BY Product_Category
ORDER BY Total_Sales DESC;

-- Monthly Sales
SELECT 
    FORMAT(Sale_Date, 'yyyy-MM') AS Month,
    SUM(Sales_Amount) AS Monthly_Sales
FROM dbo.sales
GROUP BY FORMAT(Sale_Date, 'yyyy-MM')
ORDER BY Month;

-- Top 5 Sales Representatives
SELECT TOP 5
    Sales_Rep,
    SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales
GROUP BY Sales_Rep
ORDER BY Total_Sales DESC;

-- Sales by Payment Method
SELECT 
    Payment_Method,
    SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales
GROUP BY Payment_Method
ORDER BY Total_Sales DESC;

-- Total Profit
SELECT 
    SUM((Unit_Price - Unit_Cost) * Quantity_Sold) AS Total_Profit
FROM dbo.sales;






