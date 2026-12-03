SHOW VARIABLES LIKE 'local_infile';

-- Enable local CSV file imports
SET GLOBAL local_infile = 1;

-- Remove incomplete imported records
TRUNCATE TABLE online_retail;

SELECT COUNT(*) FROM online_retail;

-- Display the columns and data types of the online_retail table
DESCRIBE online_retail;

-- Display the complete table structure
SHOW COLUMNS FROM online_retail;

-- Import the cleaned CSV dataset into MySQL

LOAD DATA LOCAL INFILE 'Your_file_path_here/cleaned_online_retail.csv'
INTO TABLE online_retail
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    @CustomerID,
    Country,
    Revenue,
    Month
)
SET CustomerID = NULLIF(@CustomerID, '');

-- Verify the total number of imported records
SELECT COUNT(*) AS Total_Rows
FROM online_retail;

-- Preview the imported sales records
SELECT *
FROM online_retail
LIMIT 5;

-- Verify the total number of records
SELECT COUNT(*) AS Total_Rows
FROM online_retail;

-- Calculate total revenue from all sales
SELECT ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM online_retail;

-- Calculate the total number of unique orders
SELECT COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM online_retail;

-- Calculate Average Order Value
SELECT ROUND(
    SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2) AS Average_Order_Value
FROM online_retail;

-- Calculate monthly revenue
SELECT
    Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM online_retail
GROUP BY Month
ORDER BY Month;

-- Find the top 10 best-selling products by quantity
SELECT
    Description,
    SUM(Quantity) AS Total_Quantity_Sold
FROM online_retail
WHERE Description IS NOT NULL
GROUP BY Description
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

-- Find the top 10 countries by total revenue
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM online_retail
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Find the top 10 customers by total revenue
SELECT
    CustomerID,
    ROUND(SUM(Revenue), 2) AS Total_Spending
FROM online_retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Spending DESC
LIMIT 10;

-- Calculate the number of orders placed by each customer
SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM online_retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Orders DESC
LIMIT 10;

-- Classify customers as one-time or repeat customers
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customers'
        ELSE 'Repeat Customers'
    END AS Customer_Type,
    COUNT(*) AS Customer_Count
FROM (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS order_count
    FROM online_retail
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
) AS customer_orders
GROUP BY Customer_Type;

-- Calculate the number of unique orders placed each month
SELECT
    Month,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM online_retail
GROUP BY Month
ORDER BY Month;

-- Calculate average order value for each country
SELECT
    Country,
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2
    ) AS Average_Order_Value
FROM online_retail
GROUP BY Country
HAVING COUNT(DISTINCT InvoiceNo) >= 10
ORDER BY Average_Order_Value DESC
LIMIT 10;

-- Verify the imported dataset and customer information
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    COUNT(DISTINCT CustomerID) AS Unique_Customers,
    SUM(CustomerID IS NULL) AS Missing_Customer_IDs
FROM online_retail;
