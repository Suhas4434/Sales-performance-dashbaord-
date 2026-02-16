📊 Sales Performance Dashboard

Built Using SQL Server 2025 & Power BI

📌 Project Overview

The Sales Performance Dashboard is an interactive business intelligence solution developed using SQL Server 2025 (Enterprise Developer Edition) and Power BI Desktop.
This project analyzes sales transaction data to provide insights into:
Overall sales performance
Profitability
Regional sales trends
Product performance
Customer behavior
Payment and channel distribution
The dashboard enables decision-makers to quickly understand key metrics and identify performance improvement opportunities.

🛠️ Tools & Technologies Used
Tool	Purpose
SQL Server 2025	Data storage and querying
SQL Server Management Studio (SSMS)	Database management
Power BI Desktop	Data visualization and dashboard creation
DAX	Data modeling and calculated measures
🗂️ Database Structure

Database Name: SalesDB
Table Name: dbo.sales

Table Columns:
Product_ID (Primary Key)
Sale_Date
Sales_Rep
Region
Sales_Amount
Quantity_Sold
Product_Category
Unit_Cost
Unit_Price
Customer_Type
Discount
Payment_Method
Sales_Channel
Region_and_Sales_Rep

🧮 SQL Data Preparation
The following SQL queries were used to generate insights:

Total Sales
SELECT SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales;

Total Quantity Sold
SELECT SUM(Quantity_Sold) AS Total_Quantity_Sold
FROM dbo.sales;

Total Profit
SELECT SUM((Unit_Price - Unit_Cost) * Quantity_Sold) AS Total_Profit
FROM dbo.sales;

Sales by Region
SELECT Region, SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales
GROUP BY Region;

Sales by Product Category
SELECT Product_Category, SUM(Sales_Amount) AS Total_Sales
FROM dbo.sales
GROUP BY Product_Category;

📈 Power BI Dashboard Components

The dashboard includes the following visuals:

🔹 KPI Cards
Total Sales
Total Profit
Total Quantity Sold
Average Sales
Profit Margin %

🔹 Bar Charts

Sales by Region
Sales by Product Category
Top 5 Sales Representatives

🔹 Donut / Pie Charts
Sales by Payment Method
Sales by Sales Channel
🔹 Slicers (Filters)

Region

Product Category
Sales Channel
Sale Date

🧮 DAX Measures Used
Total Sales
Total Sales = SUM(sales[Sales_Amount])

Total Profit
Total Profit = 
SUMX(
    sales,
    (sales[Unit_Price] - sales[Unit_Cost]) * sales[Quantity_Sold]
)

Profit Margin %
Profit Margin % = 
DIVIDE([Total Profit], [Total Sales], 0)

📊 Key Insights

Certain regions contribute significantly higher revenue compared to others.
Specific product categories drive most of the total sales.
A small group of sales representatives generate the majority of revenue.
Online sales channels may outperform offline channels.
Profit margin varies based on pricing and discount strategies.
🎯 Business Value

This dashboard helps:
Monitor sales performance in real time
Identify top-performing products and regions
Evaluate profitability

Optimize sales channels

Improve strategic decision-making

🚀 How to Run the Project

Install SQL Server 2025 Developer Edition.
Create SalesDB database.
Import sales data into dbo.sales.
Open Power BI Desktop.
Connect to SQL Server:
Server: localhost
Database: SalesDB
Load the sales table.
Create required DAX measures.

Build visuals and apply theme.

🎨 Dashboard Design Features

Clean corporate theme
Interactive slicers
Professional layout
Clear KPI indicators
Dynamic filtering capability

📌 Conclusion

The Sales Performance Dashboard provides a comprehensive overview of business performance using structured SQL queries and interactive Power BI visualizations.
It demonstrates practical knowledge of:
SQL aggregation
Data modeling
DAX calculations

Business intelligence reporting

Dashboard design best practices
