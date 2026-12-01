
CREATE DATABASE India_Sales_Analysis;

USE India_Sales_Analysis;


CREATE TABLE sales_data (
    OrderID BIGINT,
    OrderDate DATE,
    CustomerID VARCHAR(50),
    Zone VARCHAR(50),
    State VARCHAR(100),
    City VARCHAR(100),
    Category VARCHAR(100),
    SubCategory VARCHAR(100),
    Product VARCHAR(100),
    Quantity INT,
    UnitPrice_INR DECIMAL(15,2),
    DiscountPct DECIMAL(6,4),
    DiscountAmount_INR DECIMAL(15,2),
    NetSales_INR DECIMAL(15,2),
    GSTRatePct DECIMAL(6,2),
    GSTAmount_INR DECIMAL(15,2),
    InvoiceValue_INR DECIMAL(15,2),
    Cost_INR DECIMAL(15,2),
    Profit_INR DECIMAL(15,2),
    PaymentMode VARCHAR(50),
    OrderStatus VARCHAR(50)
);

SHOW TABLES;

DESCRIBE sales_data;

USE India_Sales_Analysis;

SELECT COUNT(*) AS Total_Records
FROM sales_data;

SELECT *
FROM sales_data
LIMIT 10;

USE india_sales_analysis;

SHOW TABLES;

SELECT COUNT(*) AS Total_Records
FROM india_sales_performance_analysis_dataset;

SELECT *
FROM india_sales_performance_analysis_dataset
LIMIT 10;

SELECT
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Revenue,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit,
    ROUND(AVG(NetSales_INR), 2) AS Average_Order_Value
FROM india_sales_performance_analysis_dataset;

-- Step 2: Verify the imported sales data

-- Display all tables available in the selected database

SHOW TABLES;

-- Check the structure of the sales table and its column data types

DESCRIBE india_sales_performance_analysis_dataset;

-- Count the total number of records imported into the table

SELECT COUNT(*) AS Total_Records
FROM india_sales_performance_analysis_dataset;

-- Display the first 10 records to verify the imported data

SELECT *
FROM india_sales_performance_analysis_dataset
LIMIT 10;

-- Calculate the overall sales performance KPIs

SELECT
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Revenue,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit,
    ROUND(AVG(NetSales_INR), 2) AS Average_Order_Value
FROM india_sales_performance_analysis_dataset;


-- Step 3: Category-wise Sales Analysis
-- This query calculates orders, quantity, sales and profit for each category.

SELECT
    Category,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Step 4: State-wise Sales Analysis
-- This query analyzes sales performance across different states

SELECT
    State,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY State
ORDER BY Total_Sales DESC;

-- Step 5: City-wise Sales Analysis
-- Analyze total orders, quantity, sales and profit for each city

SELECT
    City,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY City
ORDER BY Total_Sales DESC;


-- Step 6: Product-wise Sales Analysis
-- Analyze total orders, quantity, sales and profit for each product

SELECT
    Product,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY Product
ORDER BY Total_Sales DESC;


-- Step 7: Monthly Sales Analysis
-- Analyze monthly orders, quantity, sales and profit

SELECT
    YEAR(OrderDate) AS Sales_Year,
    MONTH(OrderDate) AS Sales_Month,
    MONTHNAME(OrderDate) AS Month_Name,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate),
    MONTHNAME(OrderDate)
ORDER BY
    Sales_Year,
    Sales_Month;
    
    -- Step 7A: Check OrderDate values
-- Verify whether OrderDate contains valid date values

SELECT
    COUNT(*) AS Total_Records,
    COUNT(OrderDate) AS Non_Null_Dates,
    SUM(OrderDate IS NULL) AS Null_Dates,
    MIN(OrderDate) AS Minimum_Date,
    MAX(OrderDate) AS Maximum_Date
FROM india_sales_performance_analysis_dataset;

-- Display sample OrderDate values

SELECT
    OrderDate
FROM india_sales_performance_analysis_dataset
LIMIT 10;

-- Step 7B: Verify date values and date extraction

SELECT
    OrderDate,
    YEAR(OrderDate) AS Sales_Year,
    MONTH(OrderDate) AS Sales_Month,
    MONTHNAME(OrderDate) AS Month_Name
FROM india_sales_performance_analysis_dataset
LIMIT 10;


-- Step 7D: Convert OrderDate text into proper date format

SELECT
    OrderDate,
    STR_TO_DATE(OrderDate, '%d-%m-%Y') AS Converted_Date,
    YEAR(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Sales_Year,
    MONTH(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Sales_Month,
    MONTHNAME(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Month_Name
FROM india_sales_performance_analysis_dataset
LIMIT 10;

-- Step 7E: Monthly Sales Performance Analysis

SELECT
    YEAR(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Sales_Year,
    MONTH(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Sales_Month,
    MONTHNAME(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Month_Name,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY
    YEAR(STR_TO_DATE(OrderDate, '%d-%m-%Y')),
    MONTH(STR_TO_DATE(OrderDate, '%d-%m-%Y')),
    MONTHNAME(STR_TO_DATE(OrderDate, '%d-%m-%Y'))
ORDER BY
    Sales_Year,
    Sales_Month;
    
    -- Step 8: Top 10 Cities by Sales

SELECT
    City,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;

-- Step 9: Profit by Region Analysis

SELECT
    Zone AS Region,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(NetSales_INR), 2) AS Total_Sales,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM india_sales_performance_analysis_dataset
GROUP BY Zone
ORDER BY Total_Profit DESC;



-- Step 10A: Identify exact column names in the table

DESCRIBE india_sales_performance_analysis_dataset;


-- Step 10B: Check the first column name and its encoded value

SELECT
    COLUMN_NAME,
    HEX(COLUMN_NAME) AS Column_Hex
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'india_sales_analysis'
AND TABLE_NAME = 'india_sales_performance_analysis_dataset'
ORDER BY ORDINAL_POSITION
LIMIT 1;

-- Step 10C: Display the exact first column name

SELECT
    CONCAT('[', COLUMN_NAME, ']') AS Exact_Column_Name,
    LENGTH(COLUMN_NAME) AS Column_Length
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'india_sales_analysis'
AND TABLE_NAME = 'india_sales_performance_analysis_dataset'
ORDER BY ORDINAL_POSITION
LIMIT 1;

-- Step 10D: Check duplicate OrderIDs

SELECT
    `ï»¿OrderID` AS OrderID,
    COUNT(*) AS Duplicate_Count
FROM india_sales_performance_analysis_dataset
GROUP BY `ï»¿OrderID`
HAVING COUNT(*) > 1;

-- Step 10E: Rename the first column to OrderID

ALTER TABLE india_sales_performance_analysis_dataset
RENAME COLUMN `ï»¿OrderID` TO OrderID;

-- Verify the corrected column name

DESCRIBE india_sales_performance_analysis_dataset;


-- Step 11: Check NULL values in important columns

SELECT
    COUNT(*) AS Total_Records,
    SUM(OrderID IS NULL) AS Missing_OrderID,
    SUM(OrderDate IS NULL) AS Missing_OrderDate,
    SUM(CustomerID IS NULL) AS Missing_CustomerID,
    SUM(Quantity IS NULL) AS Missing_Quantity,
    SUM(NetSales_INR IS NULL) AS Missing_NetSales,
    SUM(Profit_INR IS NULL) AS Missing_Profit
FROM india_sales_performance_analysis_dataset;


-- Step 12: Check negative values in numerical columns

SELECT
    SUM(Quantity < 0) AS Negative_Quantity,
    SUM(UnitPrice_INR < 0) AS Negative_UnitPrice,
    SUM(NetSales_INR < 0) AS Negative_NetSales,
    SUM(GSTAmount_INR < 0) AS Negative_GST,
    SUM(Cost_INR < 0) AS Negative_Cost,
    SUM(Profit_INR < 0) AS Negative_Profit
FROM india_sales_performance_analysis_dataset;


-- Step 13: Inspect records with negative profit

SELECT
    OrderID,
    Product,
    Quantity,
    NetSales_INR,
    Cost_INR,
    Profit_INR
FROM india_sales_performance_analysis_dataset
WHERE Profit_INR < 0
ORDER BY Profit_INR ASC;


SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN ROUND(Profit_INR, 2) =
                 ROUND(NetSales_INR - Cost_INR, 2)
            THEN 1 ELSE 0
        END
    ) AS Correct_Profit_Records,
    SUM(
        CASE
            WHEN ROUND(Profit_INR, 2) <>
                 ROUND(NetSales_INR - Cost_INR, 2)
            THEN 1 ELSE 0
        END
    ) AS Incorrect_Profit_Records
FROM india_sales_performance_analysis_dataset;

SELECT
    OrderID,
    COUNT(*) AS Duplicate_Count
FROM india_sales_performance_analysis_dataset
GROUP BY OrderID
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) AS Total_Records,
    SUM(OrderID IS NULL) AS Missing_OrderID,
    SUM(OrderDate IS NULL) AS Missing_OrderDate,
    SUM(CustomerID IS NULL) AS Missing_CustomerID,
    SUM(Zone IS NULL) AS Missing_Zone,
    SUM(State IS NULL) AS Missing_State,
    SUM(City IS NULL) AS Missing_City,
    SUM(Category IS NULL) AS Missing_Category,
    SUM(SubCategory IS NULL) AS Missing_SubCategory,
    SUM(Product IS NULL) AS Missing_Product,
    SUM(Quantity IS NULL) AS Missing_Quantity,
    SUM(UnitPrice_INR IS NULL) AS Missing_UnitPrice,
    SUM(DiscountPct IS NULL) AS Missing_Discount,
    SUM(NetSales_INR IS NULL) AS Missing_NetSales,
    SUM(GSTRatePct IS NULL) AS Missing_GST_Rate,
    SUM(GSTAmount_INR IS NULL) AS Missing_GST_Amount,
    SUM(InvoiceValue_INR IS NULL) AS Missing_Invoice,
    SUM(Cost_INR IS NULL) AS Missing_Cost,
    SUM(Profit_INR IS NULL) AS Missing_Profit,
    SUM(PaymentMode IS NULL) AS Missing_PaymentMode,
    SUM(OrderStatus IS NULL) AS Missing_OrderStatus
FROM india_sales_performance_analysis_dataset;


SELECT
    SUM(Quantity <= 0) AS Invalid_Quantity,
    SUM(UnitPrice_INR < 0) AS Negative_UnitPrice,
    SUM(DiscountPct < 0 OR DiscountPct > 1) AS Invalid_Discount,
    SUM(NetSales_INR < 0) AS Negative_NetSales,
    SUM(GSTAmount_INR < 0) AS Negative_GST,
    SUM(InvoiceValue_INR < 0) AS Negative_Invoice,
    SUM(Cost_INR < 0) AS Negative_Cost
FROM india_sales_performance_analysis_dataset;



-- Step 10: Data Quality and Validation Checks

-- 10.1 Check total number of records
-- Purpose: Verify the dataset contains 2,000 records.

-- 10.2 Check duplicate OrderIDs
-- Purpose: Identify duplicate order IDs.
-- Result: 0 duplicate records found.

-- 10.3 Check missing values
-- Purpose: Identify NULL values in important columns.
-- Result: 0 missing values found.

-- 10.4 Check negative and invalid values
-- Purpose: Identify invalid quantities, negative prices,
-- invalid discounts, and negative financial amounts.
-- Result: 0 invalid values found.

-- 10.5 Validate Profit Calculation
-- Formula: Profit = Net Sales - Cost.
-- Result: 2,000 correct records and 0 incorrect records.

-- 10.6 Validate GST and Invoice Calculations
-- Formula: GST = Net Sales * GST Rate / 100.
-- Formula: Invoice Value = Net Sales + GST Amount.


SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE WHEN ROUND(GSTAmount_INR, 2) =
        ROUND(NetSales_INR * GSTRatePct / 100, 2)
        THEN 1 ELSE 0 END
    ) AS Correct_GST_Records,
    SUM(
        CASE WHEN ROUND(InvoiceValue_INR, 2) =
        ROUND(NetSales_INR + GSTAmount_INR, 2)
        THEN 1 ELSE 0 END
    ) AS Correct_Invoice_Records
FROM india_sales_performance_analysis_dataset;


-- Step 10.7: Identify incorrect GST calculations

SELECT
    OrderID,
    NetSales_INR,
    GSTRatePct,
    GSTAmount_INR,
    ROUND(NetSales_INR * GSTRatePct / 100, 2) AS Expected_GST,
    ROUND(
        GSTAmount_INR -
        (NetSales_INR * GSTRatePct / 100), 2
    ) AS GST_Difference
FROM india_sales_performance_analysis_dataset
WHERE ROUND(GSTAmount_INR, 2) <>
      ROUND(NetSales_INR * GSTRatePct / 100, 2);
      
      SELECT
    OrderID,
    NetSales_INR,
    GSTRatePct,
    GSTAmount_INR,
    ROUND(
        CAST(NetSales_INR AS DECIMAL(15,2))
        * GSTRatePct / 100,
        2
    ) AS Expected_GST
FROM india_sales_performance_analysis_dataset
WHERE GSTAmount_INR <>
    ROUND(
        CAST(NetSales_INR AS DECIMAL(15,2))
        * GSTRatePct / 100,
        2
    );
    
    
    SELECT
    OrderID,
    NetSales_INR,
    GSTRatePct,
    GSTAmount_INR,
    ROUND(NetSales_INR * GSTRatePct / 100, 2) AS Expected_GST,
    ROUND(
        GSTAmount_INR -
        ROUND(NetSales_INR * GSTRatePct / 100, 2),
        2
    ) AS GST_Difference
FROM india_sales_performance_analysis_dataset
WHERE ABS(
    GSTAmount_INR -
    ROUND(NetSales_INR * GSTRatePct / 100, 2)
) > 0.001;

SELECT
    OrderID,
    NetSales_INR,
    GSTRatePct,
    GSTAmount_INR,
    ROUND(NetSales_INR * GSTRatePct / 100, 2) AS GST_From_NetSales,
    ROUND(InvoiceValue_INR - NetSales_INR, 2) AS GST_From_Invoice
FROM india_sales_performance_analysis_dataset
WHERE ABS(
    GSTAmount_INR - ROUND(InvoiceValue_INR - NetSales_INR, 2)
) < 0.02
LIMIT 20;


SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN ROUND(GSTAmount_INR, 2) =
                 ROUND(NetSales_INR * GSTRatePct / 100, 2)
            THEN 1 ELSE 0
        END
    ) AS Correct_GST_Records,
    SUM(
        CASE
            WHEN ROUND(GSTAmount_INR, 2) <>
                 ROUND(NetSales_INR * GSTRatePct / 100, 2)
            THEN 1 ELSE 0
        END
    ) AS Incorrect_GST_Records
FROM india_sales_performance_analysis_dataset;