# Retail Sales Exploratory Data Analysis (MySQL)

## Project Overview
This project performs an end-to-end Exploratory Data Analysis (EDA) on a retail sales dataset using MySQL. The objective is to validate data health, extract baseline summary statistics, and uncover actionable insights regarding sales performance, product trends, and customer purchasing behavior.

## Core EDA Phases & SQL Techniques

### 1. Data Health & Validation
*   **Duplicate Auditing:** Verified transactional uniqueness using `COUNT(*)` alongside `GROUP BY` to ensure no overlapping data pipelines corrupted the analysis.
*   **Missing Value Identification:** Systematically scanned columns (`customer_id`, `price`, `quantity`) for `NULL` or blank values to establish data completeness metrics.
*   **Data Validation:** Ran business-logic integrity checks to ensure no transactions recorded zero or negative values for `quantity` or `price` without corresponding return codes.

### 2. Descriptive & Statistical Profiling
*   **Summary Statistics:** Calculated global benchmarks including total revenue, average order value (AOV), total units sold, and standard deviations for numerical variables using `SUM()`, and `AVG()`.
*   **Numerical & Categorical Profiling:** Grouped data by categorical dimensions (e.g., product categories) to find high-performing volume drivers, while bucketing numerical metrics like average purchase age by age group into distinct ranges using `CASE WHEN`.

### 3. Business & Trend Insights
*   **Sales Over Time (Time-Series Analysis):** Aggregated revenue trends across months, and days of the week using `SUM()`.
*   **Customer Behavior Analysis:** Investigated buying patterns by isolating high-value customers, calculating purchase frequencies, and identifying which product categories frequently drive repeat business.

## Tech Stack & SQL Concepts Used
*   **Environment:** MySQL Server / MySQL Workbench
*   **Advanced SQL Features:** Window Functions (`SUM() OVER()`, `ROW_NUMBER()`), Common Table Expressions (CTEs), Date/Time Manipulation, Control Flow (`CASE WHEN`), and Multi-Variable Aggregations.

## Key Takeaways Answered by This Script
1. Which months display seasonal sales spikes, and which days of the week drive peak transactional traffic?

## How to Run
1. Load your retail sales database instance in MySQL Workbench.
2. Open and execute `Retail_Sales_Exploratory_Data_Analysis.sql` to generate the analytical reports.
