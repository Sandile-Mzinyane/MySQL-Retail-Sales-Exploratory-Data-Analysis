-- Exploratory Data Analysis

SELECT *
FROM retail_sales_staging;

DESCRIBE retail_sales_staging;

-- Data Preview
SELECT *
FROM retail_sales_staging
LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM retail_sales_staging;

-- Checking for Duplicates
SELECT *,
	ROW_NUMBER() OVER(PARTITION BY `Transaction ID`, `Date`, `Customer ID`, Gender, Age, `Product Category`, Quantity,
    `Price per Unit`, `Total Amount`) AS row_num
FROM retail_sales_staging;

WITH duplicates_cte AS
(
SELECT *,
	ROW_NUMBER() OVER(PARTITION BY `Transaction ID`, `Date`, `Customer ID`, Gender, `Product Category`, `Price per Unit`, 
    `Total Amount`) AS row_num
FROM retail_sales_staging
)

SELECT *
FROM duplicates_cte
WHERE row_num > 1;

-- Checking for Missing Values
SELECT SUM(`Transaction ID` IS NULL) AS Missing_Transactions, SUM(`Customer ID` IS NULL) AS Missing_Customer,
SUM(`Product Category` IS NULL) AS Missing_Categories, SUM(Quantity IS NULL) AS Missing_Quantities, 
SUM(`Price per Unit` IS NULL) AS Missing_Price_Units, SUM(`Total Amount` IS NULL) AS Missing_Totals
FROM retail_sales_staging;

-- Data Validation

-- Negative Quantities
SELECT *
FROM retail_sales_staging
WHERE Quantity < 0;

-- Negative Prices
SELECT *
FROM retail_sales_staging
WHERE `Price per Unit` < 0;

-- Unlikely Ages
SELECT Age
FROM retail_sales_staging
WHERE Age > 120 OR Age < 0;

-- Summary Statistics

SELECT *
FROM retail_sales_staging;

SELECT AVG(`Total Amount`) AS Total_Average
FROM retail_sales_staging;

SELECT MIN(`Total Amount`) AS Minimum_Amount
FROM retail_sales_staging;

SELECT MAX(`Total Amount`) AS Maximum_Amount
FROM retail_sales_staging;

SELECT SUM(`Total Amount`) AS Total_Sales
FROM retail_sales_staging;

-- Categorical Variables

SELECT `Product Category`, COUNT(*) AS Num_Of_Sales
FROM retail_sales_staging
GROUP BY `Product Category`
ORDER BY Num_Of_Sales DESC;

SELECT `Product Category`, SUM(`Total Amount`) AS Categorical_Amount
FROM retail_sales_staging
GROUP BY `Product Category`
ORDER BY Categorical_Amount DESC;

-- Numerical Variables

-- Average Spending Per Transaction
SELECT ROUND(AVG(`Total Amount`),2) AS Average_Per_Transaction
FROM retail_sales_staging;

-- Sales Over Time
SELECT  `Date`, SUM(`Total Amount`) AS `Daily Revenue`
FROM retail_sales_staging
GROUP BY `Date`
ORDER BY `Daily Revenue` DESC;

SELECT SUBSTRING(`Date`, 1, 7) AS `Month`, SUM(`Total Amount`) AS `Monthly Revenue`
FROM retail_sales_staging
WHERE SUBSTRING(`Date`, 1, 7)
GROUP BY `Month`
ORDER BY 1;	

SELECT SUBSTRING(`Date`, 1, 7) AS `Month`, SUM(Quantity) AS `Monthly_Quantity`
FROM retail_sales_staging
WHERE SUBSTRING(`Date`, 1, 7)
GROUP BY `Month`
ORDER BY 1;	

-- Customer Behvior

-- Highest Spending Customers
SELECT `Customer ID`, SUM(`Total Amount`) AS Total_Amount
FROM retail_sales_staging
GROUP BY `Customer ID`
ORDER BY 2 DESC
LIMIT 10;

-- Average by Gender
SELECT Gender, AVG(`Total Amount`) AS Average_by_Gender
FROM retail_sales_staging
GROUP BY Gender
ORDER BY Average_by_Gender DESC
LIMIT 10;

-- Average Purchase by Age Group
SELECT
CASE
	WHEN Age < 25 THEN "Under 25"
    WHEN Age BETWEEN 25 AND 40 THEN "25-40"
    WHEN Age BETWEEN 41 AND 60 THEN "41-60"
    ELSE "60+"
    END AS Age_Group,
AVG(`Total Amount`) AS AVG_Purchase
FROM retail_sales_staging
GROUP BY Age_Group;