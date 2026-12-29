# Project Title
-- Bank Customer Churn & Retention Analytics Using SQL 

-- creating DataBase
CREATE DATABASE bank_churn_project;
USE bank_churn_project;

-- Creating the analysis table
CREATE TABLE churn_analysis AS
SELECT *
FROM churn_staging;

-- Verifing the total number of rows
SELECT COUNT(*) AS total_rows
FROM churn_staging;

-- Finding NULL values
SELECT COUNT(*)
FROM churn_staging;
SELECT
    SUM(CASE WHEN CustomerId IS NULL THEN 1 ELSE 0 END) AS null_customerid,
    SUM(CASE WHEN CreditScore IS NULL THEN 1 ELSE 0 END) AS null_creditscore,
    SUM(CASE WHEN Geography IS NULL THEN 1 ELSE 0 END) AS null_geography,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS null_gender,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN Tenure IS NULL THEN 1 ELSE 0 END) AS null_tenure,
    SUM(CASE WHEN Balance IS NULL THEN 1 ELSE 0 END) AS null_balance,
    SUM(CASE WHEN NumOfProducts IS NULL THEN 1 ELSE 0 END) AS null_products,
    SUM(CASE WHEN HasCrCard IS NULL THEN 1 ELSE 0 END) AS null_creditcard,
    SUM(CASE WHEN IsActiveMember IS NULL THEN 1 ELSE 0 END) AS null_active,
    SUM(CASE WHEN EstimatedSalary IS NULL THEN 1 ELSE 0 END) AS null_salary,
    SUM(CASE WHEN Exited IS NULL THEN 1 ELSE 0 END) AS null_exited
FROM churn_staging;

-- Finding duplicate rows
SELECT
    CustomerId,
    COUNT(*) AS occurrences
FROM churn_staging
GROUP BY CustomerId
HAVING COUNT(*) > 1;

SELECT
    RowNumber,
    CustomerId,
    COUNT(*) AS occurrences
FROM churn_staging
GROUP BY
    RowNumber, CustomerId, Surname, CreditScore, Geography,
    Gender, Age, Tenure, Balance, NumOfProducts,
    HasCrCard, IsActiveMember, EstimatedSalary, Exited
HAVING COUNT(*) > 1;

-- Inspecting invalid or unusual values
SELECT *
FROM churn_staging
WHERE
    CreditScore < 0 OR CreditScore > 850
    OR Age < 18 OR Age > 120
    OR Tenure < 0 OR Tenure > 10
    OR NumOfProducts < 1 OR NumOfProducts > 4
    OR HasCrCard NOT IN (0, 1)
    OR IsActiveMember NOT IN (0, 1)
    OR Exited NOT IN (0, 1)
    OR Balance < 0
    OR EstimatedSalary < 0;
    
-- Checking allowed categories
    SELECT DISTINCT Geography
FROM churn_staging;

SELECT DISTINCT Gender
FROM churn_staging;

-- Checking the column data types
DESCRIBE churn_staging;

-- Checking duplicate customer IDs
SELECT
    CustomerId,
    COUNT(*) AS occurrences
FROM churn_staging
GROUP BY CustomerId
HAVING COUNT(*) > 1;

-- Finding completely duplicated rows from  project
SELECT
    RowNumber,
    CustomerId,
    Surname,
    CreditScore,
    Geography,
    Gender,
    Age,
    Tenure,
    Balance,
    NumOfProducts,
    HasCrCard,
    IsActiveMember,
    EstimatedSalary,
    Exited,
    COUNT(*) AS occurrences
FROM churn_staging
GROUP BY
    RowNumber,
    CustomerId,
    Surname,
    CreditScore,
    Geography,
    Gender,
    Age,
    Tenure,
    Balance,
    NumOfProducts,
    HasCrCard,
    IsActiveMember,
    EstimatedSalary,
    Exited
HAVING COUNT(*) > 1;

-- Checking numeric values
SELECT *
FROM churn_staging
WHERE
    CreditScore < 0 OR CreditScore > 850
    OR Age < 18 OR Age > 120
    OR Tenure < 0 OR Tenure > 10
    OR NumOfProducts < 1 OR NumOfProducts > 4
    OR HasCrCard NOT IN (0, 1)
    OR IsActiveMember NOT IN (0, 1)
    OR Exited NOT IN (0, 1)
    OR Balance < 0
    OR EstimatedSalary < 0;
    
    -- Checking the Geography column
    SELECT DISTINCT Geography
FROM churn_staging;

-- Checking the Gender column
SELECT DISTINCT Gender
FROM churn_staging;

-- Checking for blank or whitespace-only text
SELECT
    SUM(CASE WHEN TRIM(Geography) = '' THEN 1 ELSE 0 END) AS blank_geography,
    SUM(CASE WHEN TRIM(Gender) = '' THEN 1 ELSE 0 END) AS blank_gender,
    SUM(CASE WHEN TRIM(Surname) = '' THEN 1 ELSE 0 END) AS blank_surname
FROM churn_staging;

-- Checking for unexpected categories
SELECT Geography, COUNT(*) AS customer_count
FROM churn_staging
GROUP BY Geography
ORDER BY customer_count DESC;

-- Verifying column names and data types
DESCRIBE churn_staging;
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN CustomerId IS NULL THEN 1 ELSE 0 END) AS missing_customer_ids,
    COUNT(DISTINCT CustomerId) AS unique_customer_ids,
    COUNT(DISTINCT Geography) AS geography_categories,
    COUNT(DISTINCT Gender) AS gender_categories
FROM churn_staging;

# Project Title
-- Bank Customer Churn & Retention Analytics Using SQL 

## Module 1: Customer Churn Overview

-- Business Problem 1:** What is the total number of customers in the bank's customer database?

 -- Business Problem 2:** How many customers have left the bank, and how many customers have remained?

-- Business Problem 3:** What is the overall customer churn rate of the bank?

-- Business Problem 4:** What percentage of customers have been retained by the bank?

-- Business Problem 5:** What is the ratio of churned customers to retained customers?

-- Module 2: Geographical Analysis

-- Business Problem 6:** Which country has the highest number of customers?

-- Business Problem 7:** Which country has the highest customer churn rate?

-- Business Problem 8:** Which country contributes the largest number of churned customers?

-- Business Problem 9:** How do customer retention rates differ across countries?

-- Business Problem 10:** Which country has the lowest customer churn rate?

--  Module 3: Customer Demographic Analysis

-- Business Problem 11:** What is the average age of customers who have left the bank compared with customers who have stayed?

-- Business Problem 12:** Which age group has the highest customer churn rate?

-- Business Problem 13:** How does customer churn differ between male and female customers?

-- Business Problem 14:** Which gender contributes the highest number of churned customers?

-- Business Problem 15:** Which age groups have the highest number of retained customers?

-- Module 4: Customer Tenure Analysis

-- Business Problem 16:** How does customer churn rate vary according to the number of years customers have been with the bank?

-- Business Problem 17:** Which tenure group has the highest customer churn rate?

-- Business Problem 18:** Do customers with shorter tenure have a higher churn rate than long-term customers?

-- Business Problem 19:** Which tenure group contributes the largest number of churned customers?

-- Business Problem 20:** What is the average tenure of churned customers compared with retained customers?

-- Module 5: Banking Product Analysis

-- Business Problem 21:** How does customer churn rate vary according to the number of bank products held by customers?

-- Business Problem 22:** Which product-count group has the highest customer churn rate?

-- Business Problem 23:** Do customers holding only one bank product have a higher churn rate than customers holding multiple products?

-- Business Problem 24:** How many customers hold each number of bank products?

-- Business Problem 25:** Which product-count group contributes the largest number of churned customers?

-- Module 6: Customer Activity and Credit Card Analysis

-- Business Problem 26:** Are inactive bank members more likely to leave than active members?

-- Business Problem 27:** What percentage of active and inactive customers have left the bank?

-- Business Problem 28:** How does customer churn differ between customers who have a credit card and those who do not?

-- Business Problem 29:** Which combination of account activity and credit card ownership has the highest churn rate?

-- Business Problem 30:** Which customer group contributes the highest number of churned customers based on activity status?

-- Module 7: Credit Score Analysis

-- Business Problem 31:** What is the average credit score of churned customers compared with retained customers?

-- Business Problem 32:** Which credit score group has the highest customer churn rate?

-- Business Problem 33:** How does customer churn vary across low, medium, and high credit score groups?

-- Business Problem 34:** Do customers with higher credit scores have different churn rates from customers with lower credit scores?

-- Business Problem 35:** Which credit score group contributes the largest number of churned customers?

-- Module 8: Account Balance and Salary Analysis

-- Business Problem 36:** What is the average account balance of churned customers compared with retained customers?

-- Business Problem 37:** Which account balance group has the highest customer churn rate?

-- Business Problem 38:** How does customer churn differ between customers with zero balances and customers with positive balances?

-- Business Problem 39:** What is the average estimated salary of churned customers compared with retained customers?

-- Business Problem 40:** Which estimated salary group has the highest customer churn rate?

## Module 9: Combined Customer Segmentation

-- Business Problem 41:** Which combination of country and age group has the highest customer churn rate?

-- Business Problem 42:** Which combination of gender and account activity status has the highest customer churn rate?

-- Business Problem 43:** Which combination of tenure and number of bank products has the highest customer churn rate?

-- Business Problem 44:** Which combination of age group and account balance group contributes the largest number of churned customers?

-- Business Problem 45:** Which customer segment has both a high churn rate and a substantial number of customers?

-- Module 10: Retention Strategy and Business Insights

-- Business Problem 46:** Which customer segments should the bank prioritize for further retention analysis based on their churn rates and customer counts?

-- Business Problem 47:** How many customers belong to multiple high-churn segments, such as inactive membership, older age groups, or particular product-count groups?

-- Business Problem 48:** What proportion of the bank's total churned customers comes from its three largest churn-contributing customer segments?

-- Business Problem 49:** Which customer characteristics show the strongest differences between churned and retained customers?

-- Business Problem 50:** Based on the analysis, what data-driven customer retention recommendations can be proposed to help the bank reduce future churn?

-- Step 1: Business Problem
-- What is the total number of customers in the bank's customer database?

-- Step 2: Business Objective
-- To determine the total customer base available for bank customer churn and retention analysis.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Column: All records (rows)

-- Step 4: SQL Query
SELECT
    COUNT(*) AS total_customers
FROM churn_staging;

-- Step 5: Result Interpretation
-- The dataset contains 10,000 customer records available for analysis.

-- Step 6: Business Insight and Recommendation
-- Insight: The dataset provides a customer base of 10,000 records for investigating customer churn and retention.
-- Recommendation: Use this population as the baseline for subsequent churn analysis.

-- Business Problem 2: Churned Customers vs Retained Customers

-- Step 1: Business Problem
-- How many customers have left the bank, and how many customers have remained?

-- Step 2: Business Objective
-- To identify the number of churned and retained customers and understand the bank's customer retention situation.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Exited

-- Step 4: SQL Query
SELECT
    Exited,
    COUNT(*) AS customer_count
FROM churn_staging
GROUP BY Exited
ORDER BY Exited;

-- Step 5: Result Interpretation
-- Exited = 0 represents customers who stayed with the bank.
-- Exited = 1 represents customers who left the bank.
-- Use the actual query output to identify the number of retained and churned customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results show the distribution of customers who stayed and those who left the bank.
-- Recommendation: Use the churned customer count to assess the scale of customer loss and guide further retention analysis.

-- Business Problem 3: Overall Customer Churn Rate

-- Step 1: Business Problem
-- What is the overall customer churn rate of the bank?

-- Step 2: Business Objective
-- To calculate the percentage of customers who have left the bank and measure the bank's overall customer churn level.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Exited

-- Step 4: SQL Query
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging;

-- Step 5: Result Interpretation
-- Total customers represents all customer records in the dataset.
-- Churned customers represents customers who left the bank (Exited = 1).
-- Churn rate percentage represents the percentage of customers who left the bank.

-- Step 6: Business Insight and Recommendation
-- Insight: The overall churn rate indicates the proportion of the customer base lost in the dataset.
-- Recommendation: Use the overall churn rate as a baseline to compare churn across different customer segments.

-- Business Problem 4: Customer Retention Rate

-- Step 1: Business Problem
-- What percentage of customers have been retained by the bank?

-- Step 2: Business Objective
-- To calculate the percentage of customers who have remained with the bank and assess its customer retention level.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Column: Exited

-- Step 4: SQL Query
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS retention_rate_percentage
FROM churn_staging;

-- Step 5: Result Interpretation
-- Total customers represents all customer records in the dataset.
-- Retained customers represents customers who stayed with the bank (Exited = 0).
-- Retention rate percentage represents the percentage of customers who stayed with the bank.

-- Step 6: Business Insight and Recommendation
-- Insight: The retention rate indicates the proportion of the customer base that remained with the bank.
-- Recommendation: Compare the retention rate with the churn rate to understand the overall customer retention situation and identify opportunities for improvement.

-- Business Problem 5: Ratio of Churned Customers to Retained Customers

-- Step 1: Business Problem
-- What is the ratio of churned customers to retained customers?

-- Step 2: Business Objective
-- To compare the number of customers who left the bank with the number who stayed and understand the relative scale of customer loss.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Column: Exited

-- Step 4: SQL Query
SELECT
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 1.0
        / NULLIF(SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END), 0),
        3
    ) AS churned_to_retained_ratio
FROM churn_staging;

-- Step 5: Result Interpretation
-- Churned customers represents customers who left the bank (Exited = 1).
-- Retained customers represents customers who stayed with the bank (Exited = 0).
-- Churned-to-retained ratio compares the number of churned customers with the number of retained customers.
-- A ratio below 1 means there are fewer churned customers than retained customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The ratio helps the bank understand customer loss relative to its retained customer base.
-- Recommendation: Monitor this ratio alongside churn and retention rates to assess customer retention performance.

-- Business Problem 6: Country with the Highest Number of Customers

-- Step 1: Business Problem
-- Which country has the highest number of customers?

-- Step 2: Business Objective
-- To identify the country contributing the largest number of customers to the bank's customer base.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Geography, CustomerId

-- Step 4: SQL Query
SELECT
    Geography,
    COUNT(CustomerId) AS total_customers
FROM churn_staging
GROUP BY Geography
ORDER BY total_customers DESC;

-- Step 5: Result Interpretation
-- The query displays the number of customers in each country.
-- The country listed first has the highest number of customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results show how the bank's customer base is distributed across countries.
-- Recommendation: Use the country-wise customer distribution to understand the bank's geographical customer base and support further regional churn analysis.

-- Business Problem 7: Country with the Highest Customer Churn Rate

-- Step 1: Business Problem
-- Which country has the highest customer churn rate?

-- Step 2: Business Objective
-- To compare customer churn rates across countries and identify the country with the highest proportion of customers leaving the bank.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Geography, Exited

-- Step 4: SQL Query
SELECT
    Geography,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY Geography
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- The query calculates the total customers, churned customers, and churn rate for each country.
-- The country listed first has the highest churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results identify which country has the highest proportion of customers leaving the bank.
-- Recommendation: Investigate customer needs and retention opportunities in the country with the highest churn rate before deciding on targeted actions.

-- Business Problem 8: Country Contributing the Largest Number of Churned Customers

-- Step 1: Business Problem
-- Which country contributes the largest number of churned customers?

-- Step 2: Business Objective
-- To identify the country contributing the highest number of customers who have left the bank and understand where customer losses are concentrated.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Geography, Exited

-- Step 4: SQL Query
SELECT
    Geography,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers
FROM churn_staging
GROUP BY Geography
ORDER BY churned_customers DESC;

-- Step 5: Result Interpretation
-- The query displays the total customers and churned customers for each country.
-- The country listed first contributes the largest number of churned customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results show where the largest number of customer losses is concentrated geographically.
-- Recommendation: Consider customer retention initiatives in countries with high churned-customer counts, while also comparing their churn rates to account for differences in customer population size.

-- Business Problem 9: Country-wise Customer Retention Rates

-- Step 1: Business Problem
-- How do customer retention rates differ across countries?

-- Step 2: Business Objective
-- To compare the percentage of customers retained by the bank in each country and identify geographical differences in customer retention.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Geography, Exited

-- Step 4: SQL Query
SELECT
    Geography,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS retention_rate_percentage
FROM churn_staging
GROUP BY Geography
ORDER BY retention_rate_percentage DESC;

-- Step 5: Result Interpretation
-- The query calculates the total customers, retained customers, and retention rate for each country.
-- Countries with higher retention rates have a greater proportion of customers who stayed with the bank.

-- Step 6: Business Insight and Recommendation
-- Insight: The results reveal differences in customer retention rates across countries.
-- Recommendation: Study retention practices and customer needs in countries with higher retention rates, and investigate potential improvement opportunities in countries with lower rates.

-- Business Problem 10: Country with the Lowest Customer Churn Rate

-- Step 1: Business Problem
-- Which country has the lowest customer churn rate?

-- Step 2: Business Objective
-- To identify the country with the lowest proportion of customers leaving the bank and understand where customer retention is strongest.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Geography, Exited

-- Step 4: SQL Query
SELECT
    Geography,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY Geography
ORDER BY churn_rate_percentage ASC;

-- Step 5: Result Interpretation
-- The query calculates the churn rate for each country.
-- The country listed first has the lowest customer churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results identify the country with the lowest proportion of customers leaving the bank.
-- Recommendation: Investigate customer characteristics and retention patterns in this country to identify practices or conditions worth exploring in other regions. Do not assume these factors caused the lower churn rate without further evidence.

-- Business Problem 11: Average Age of Churned vs Retained Customers

-- Step 1: Business Problem
-- What is the average age of customers who have left the bank compared with customers who have stayed?

-- Step 2: Business Objective
-- To compare the average ages of churned and retained customers and understand whether customer age differs between the two groups.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Age, Exited

-- Step 4: SQL Query
SELECT
    Exited,
    CASE
        WHEN Exited = 1 THEN 'Churned Customers'
        WHEN Exited = 0 THEN 'Retained Customers'
    END AS customer_status,
    COUNT(*) AS total_customers,
    ROUND(AVG(Age), 2) AS average_age
FROM churn_staging
GROUP BY Exited
ORDER BY Exited;

-- Step 5: Result Interpretation
-- Exited = 0 represents customers who stayed with the bank.
-- Exited = 1 represents customers who left the bank.
-- Compare the average_age values to determine which group is older on average.

-- Step 6: Business Insight and Recommendation
-- Insight: The results show whether the average age differs between churned and retained customers.
-- Recommendation: If a meaningful difference appears, analyze churn rates across age groups before developing age-specific retention strategies.

-- Business Problem 12: Age Group with the Highest Customer Churn Rate

-- Step 1: Business Problem
-- Which age group has the highest customer churn rate?

-- Step 2: Business Objective
-- To identify which age groups have the highest percentage of customers leaving the bank and help the bank identify customer segments for further retention analysis.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Age, Exited

-- Age groups used:
-- Under 30
-- 30-39
-- 40-49
-- 50 and above

-- Step 4: SQL Query

SELECT
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50 and above'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY age_group
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- age_group: The age category of customers.
-- total_customers: The total number of customers in that age group.
-- churned_customers: The number of customers who left the bank in that age group.
-- churn_rate_percentage: The percentage of customers in that age group who left the bank.
-- The first row shows the age group with the highest churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: Compare churn_rate_percentage across the age groups to identify which group has the highest churn rate.
-- Recommendation: Investigate the needs and banking experience of the highest-churn age group before proposing targeted retention strategies.

-- Business Problem 13: Customer Churn by Gender

-- Step 1: Business Problem
-- How does customer churn differ between male and female customers?

-- Step 2: Business Objective
-- To compare customer churn rates between male and female customers and identify whether churn patterns differ by gender.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Gender, Exited

-- Step 4: SQL Query

SELECT
    Gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY Gender
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- Gender: The gender category of the customers.
-- total_customers: The total number of customers in each gender category.
-- churned_customers: The number of customers who left the bank.
-- retained_customers: The number of customers who stayed with the bank.
-- churn_rate_percentage: The percentage of customers in each gender category who left the bank.
-- Compare the churn_rate_percentage values to identify which gender has the higher churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show whether customer churn rates differ between male and female customers.
-- Recommendation: If a difference exists, investigate other factors such as age, country, account activity, and number of bank products before developing targeted retention strategies.

-- Business Problem 14: Gender Contributing the Highest Number of Churned Customers

-- Step 1: Business Problem
-- Which gender contributes the highest number of churned customers?

-- Step 2: Business Objective
-- To identify which gender category contributes the largest number of customers who have left the bank and help the bank understand where churn is concentrated.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Gender, Exited

-- Step 4: SQL Query

SELECT
    Gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(
            (SELECT SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END)
             FROM churn_staging),
            0
        ),
        2
    ) AS percentage_of_total_churned
FROM churn_staging
GROUP BY Gender
ORDER BY churned_customers DESC;

-- Step 5: Result Interpretation
-- Gender: The gender category of customers.
-- total_customers: The total number of customers in that gender category.
-- churned_customers: The number of customers who left the bank in that category.
-- percentage_of_total_churned: The percentage of all churned customers belonging to that gender category.
-- The first row identifies the gender contributing the highest number of churned customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show which gender accounts for the largest number of churned customers.
-- Recommendation: Compare the churn count with each gender's total customer count and churn rate before deciding where further retention analysis is needed.

-- Business Problem 15: Age Groups with the Highest Number of Retained Customers

-- Step 1: Business Problem
-- Which age groups have the highest number of retained customers?

-- Step 2: Business Objective
-- To identify the age groups with the largest number of customers who remain with the bank and understand where customer retention is concentrated.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Age, Exited

-- Age groups used:
-- Under 30
-- 30-39
-- 40-49
-- 50 and above

-- Step 4: SQL Query

SELECT
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50 and above'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS retention_rate_percentage
FROM churn_staging
GROUP BY age_group
ORDER BY retained_customers DESC;

-- Step 5: Result Interpretation
-- age_group: The age category of customers.
-- total_customers: The total number of customers in each age group.
-- retained_customers: The number of customers who stayed with the bank in each age group.
-- retention_rate_percentage: The percentage of customers in each age group who stayed with the bank.
-- The first row shows the age group with the highest number of retained customers.
-- A high retained-customer count does not necessarily mean that the group has the highest retention rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will identify which age groups contribute the largest number of retained customers.
-- Recommendation: Compare retained-customer counts with retention rates and churn rates to identify which age groups maintain strong relationships with the bank and which may need further attention.

-- Business Problem 16: Customer Churn Rate by Tenure

-- Step 1: Business Problem
-- How does customer churn rate vary according to the number of years customers have been with the bank?

-- Step 2: Business Objective
-- To analyze customer churn rates across different tenure levels and identify how the length of a customer's relationship with the bank is associated with churn.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Tenure, Exited

-- Step 4: SQL Query

SELECT
    Tenure AS years_with_bank,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY Tenure
ORDER BY Tenure;

-- Step 5: Result Interpretation
-- years_with_bank: The number of years customers have been with the bank.
-- total_customers: The total number of customers at each tenure level.
-- churned_customers: The number of customers who left the bank at each tenure level.
-- churn_rate_percentage: The percentage of customers at each tenure level who left the bank.
-- Compare churn_rate_percentage across tenure levels to identify patterns in customer churn.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show how churn rates differ across customers with different tenure levels.
-- Recommendation: If certain tenure levels show higher churn rates, investigate customer needs and service experiences at those levels before designing retention initiatives. These results show an association, not proof that tenure causes churn.

-- Business Problem 17: Tenure Group with the Highest Customer Churn Rate

-- Step 1: Business Problem
-- Which tenure group has the highest customer churn rate?

-- Step 2: Business Objective
-- To group customers by the number of years they have been with the bank and identify which tenure group has the highest percentage of churned customers.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Tenure, Exited

-- Tenure groups used:
-- 0-2 years
-- 3-5 years
-- 6-8 years
-- 9-10 years

-- Step 4: SQL Query

SELECT
    CASE
        WHEN Tenure BETWEEN 0 AND 2 THEN '0-2 years'
        WHEN Tenure BETWEEN 3 AND 5 THEN '3-5 years'
        WHEN Tenure BETWEEN 6 AND 8 THEN '6-8 years'
        WHEN Tenure BETWEEN 9 AND 10 THEN '9-10 years'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY tenure_group
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- tenure_group: The category representing the number of years customers have been with the bank.
-- total_customers: The total number of customers in each tenure group.
-- churned_customers: The number of customers who left the bank in each tenure group.
-- churn_rate_percentage: The percentage of customers in each tenure group who left the bank.
-- The first row shows the tenure group with the highest churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will identify which tenure group has the highest percentage of churned customers.
-- Recommendation: Investigate the customer experience and service needs of the highest-churn tenure group before proposing targeted retention strategies.

-- Business Problem 18: Churn Rate of Short-Tenure vs Long-Tenure Customers

-- Step 1: Business Problem
-- Do customers with shorter tenure have a higher churn rate than long-term customers?

-- Step 2: Business Objective
-- To compare the churn rates of customers who have been with the bank for fewer years and those who have maintained a longer relationship with the bank.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Tenure, Exited

-- Tenure categories used:
-- Short tenure: 0-5 years
-- Long tenure: 6-10 years

-- Step 4: SQL Query

SELECT
    CASE
        WHEN Tenure BETWEEN 0 AND 5 THEN 'Short Tenure (0-5 years)'
        WHEN Tenure BETWEEN 6 AND 10 THEN 'Long Tenure (6-10 years)'
    END AS tenure_category,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY tenure_category
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- tenure_category: Indicates whether customers have short or long tenure.
-- total_customers: The total number of customers in each tenure category.
-- churned_customers: The number of customers who left the bank in each category.
-- churn_rate_percentage: The percentage of customers in each category who left the bank.
-- Compare the churn_rate_percentage values to determine whether short-tenure or long-tenure customers have a higher churn rate.
-- The first row shows the category with the higher churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show whether churn is more common among short-tenure or long-tenure customers.
-- Recommendation: If short-tenure customers have a higher churn rate, examine onboarding and early customer engagement. If long-tenure customers have a higher churn rate, investigate changing customer needs and service satisfaction. Use the actual results to guide further analysis.

-- Business Problem 19: Tenure Group Contributing the Largest Number of Churned Customers

-- Step 1: Business Problem
-- Which tenure group contributes the largest number of churned customers?

-- Step 2: Business Objective
-- To identify the tenure group with the highest number of customers who have left the bank and understand where churn is concentrated by length of customer relationship.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Tenure, Exited

-- Tenure groups used:
-- 0-2 years
-- 3-5 years
-- 6-8 years
-- 9-10 years

-- Step 4: SQL Query

SELECT
    CASE
        WHEN Tenure BETWEEN 0 AND 2 THEN '0-2 years'
        WHEN Tenure BETWEEN 3 AND 5 THEN '3-5 years'
        WHEN Tenure BETWEEN 6 AND 8 THEN '6-8 years'
        WHEN Tenure BETWEEN 9 AND 10 THEN '9-10 years'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(
            (SELECT SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END)
             FROM churn_staging),
            0
        ),
        2
    ) AS percentage_of_total_churned
FROM churn_staging
GROUP BY tenure_group
ORDER BY churned_customers DESC;

-- Step 5: Result Interpretation
-- tenure_group: The category representing the number of years customers have been with the bank.
-- total_customers: The total number of customers in each tenure group.
-- churned_customers: The number of customers who left the bank in each tenure group.
-- percentage_of_total_churned: The percentage of all churned customers belonging to each tenure group.
-- The first row shows the tenure group contributing the largest number of churned customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will identify which tenure group accounts for the largest share of churned customers.
-- Recommendation: Compare the churn count with the group's total customer count and churn rate before prioritizing retention efforts. A large churn count does not necessarily mean the group has the highest churn rate.

-- Business Problem 20: Average Tenure of Churned vs Retained Customers

-- Step 1: Business Problem
-- What is the average tenure of churned customers compared with retained customers?

-- Step 2: Business Objective
-- To compare the average number of years churned and retained customers have been with the bank and identify differences in their relationship duration.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: Tenure, Exited

-- Step 4: SQL Query

SELECT
    CASE
        WHEN Exited = 1 THEN 'Churned Customers'
        WHEN Exited = 0 THEN 'Retained Customers'
    END AS customer_status,
    COUNT(*) AS total_customers,
    ROUND(AVG(Tenure), 2) AS average_tenure_years
FROM churn_staging
GROUP BY Exited
ORDER BY Exited;

-- Step 5: Result Interpretation
-- customer_status: Indicates whether customers left or stayed with the bank.
-- total_customers: The number of customers in each status group.
-- average_tenure_years: The average number of years customers in each group have been with the bank.
-- Compare the average_tenure_years values to determine which group has a higher average tenure.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show whether churned and retained customers differ in their average tenure.
-- Recommendation: If average tenure differs between the groups, investigate customer experience at different relationship stages before developing retention strategies. The comparison identifies an association, not proof that tenure causes churn.

-- Business Problem 21: Customer Churn Rate by Number of Bank Products

-- Step 1: Business Problem
-- How does customer churn rate vary according to the number of bank products held by customers?

-- Step 2: Business Objective
-- To analyze churn rates based on the number of bank products customers hold and identify product-count groups that may require further retention analysis.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: NumOfProducts, Exited

-- Step 4: SQL Query

SELECT
    NumOfProducts AS number_of_products,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- Step 5: Result Interpretation
-- number_of_products: The number of bank products held by each customer.
-- total_customers: The total number of customers in each product-count group.
-- churned_customers: The number of customers who left the bank in each group.
-- retained_customers: The number of customers who stayed with the bank in each group.
-- churn_rate_percentage: The percentage of customers in each group who left the bank.
-- Compare churn_rate_percentage across product-count groups to identify differences in churn.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show how customer churn rates differ according to the number of bank products held.
-- Recommendation: Investigate product suitability, customer needs, and service experience in groups with higher churn rates before considering product-specific retention strategies.

-- Business Problem 22: Product-Count Group with the Highest Customer Churn Rate

-- Step 1: Business Problem
-- Which product-count group has the highest customer churn rate?

-- Step 2: Business Objective
-- To identify the number-of-products group with the highest percentage of customers leaving the bank and help the bank determine which groups need further investigation.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: NumOfProducts, Exited

-- Step 4: SQL Query

SELECT
    NumOfProducts AS number_of_products,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY NumOfProducts
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- number_of_products: The number of bank products held by customers.
-- total_customers: The total number of customers in each product-count group.
-- churned_customers: The number of customers who left the bank in each group.
-- churn_rate_percentage: The percentage of customers in each group who left the bank.
-- The first row identifies the product-count group with the highest churn rate.
-- Check total_customers alongside the churn rate because some groups may contain relatively few customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will identify which product-count group has the highest customer churn rate.
-- Recommendation: Examine the product needs and experiences of customers in that group. Consider both the churn rate and group size before prioritizing retention actions.

-- Business Problem 23: Churn Rate of Customers Holding One Product vs Multiple Products

-- Step 1: Business Problem
-- Do customers holding only one bank product have a higher churn rate than customers holding multiple products?

-- Step 2: Business Objective
-- To compare the churn rates of customers holding one product with those holding more than one product and identify differences in customer retention.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: NumOfProducts, Exited

-- Customer groups used:
-- Single Product: Customers holding exactly one product
-- Multiple Products: Customers holding more than one product

-- Step 4: SQL Query

SELECT
    CASE
        WHEN NumOfProducts = 1 THEN 'Single Product'
        WHEN NumOfProducts > 1 THEN 'Multiple Products'
    END AS product_category,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY product_category
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- product_category: Indicates whether customers hold one product or multiple products.
-- total_customers: The total number of customers in each category.
-- churned_customers: The number of customers who left the bank in each category.
-- churn_rate_percentage: The percentage of customers in each category who left the bank.
-- Compare the churn_rate_percentage values to determine which category has the higher churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show whether customers holding one product or multiple products have a higher churn rate.
-- Recommendation: If one category has a higher churn rate, investigate product suitability and customer satisfaction in that category before planning retention initiatives. This comparison shows an association, not proof that product count causes churn.

-- Business Problem 24: Number of Customers Holding Each Number of Bank Products

-- Step 1: Business Problem
-- How many customers hold each number of bank products?

-- Step 2: Business Objective
-- To understand how customers are distributed across different product-count groups and identify the most common number of bank products held by customers.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: NumOfProducts

-- Step 4: SQL Query

SELECT
    NumOfProducts AS number_of_products,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM churn_staging),
        2
    ) AS percentage_of_customers
FROM churn_staging
GROUP BY NumOfProducts
ORDER BY total_customers DESC;

-- Step 5: Result Interpretation
-- number_of_products: The number of bank products held by each customer.
-- total_customers: The number of customers in each product-count group.
-- percentage_of_customers: The percentage of all customers belonging to each group.
-- The first row shows the product-count group with the largest number of customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show how customers are distributed across the different product-count groups.
-- Recommendation: Use the customer distribution alongside churn rates to identify large customer groups and product-count groups that may need further retention analysis. Do not assume that holding more products automatically improves retention.

-- Business Problem 25: Product-Count Group Contributing the Largest Number of Churned Customers

-- Step 1: Business Problem
-- Which product-count group contributes the largest number of churned customers?

-- Step 2: Business Objective
-- To identify which group based on the number of bank products accounts for the largest number of customers who left the bank.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: NumOfProducts, Exited

-- Step 4: SQL Query

SELECT
    NumOfProducts AS number_of_products,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(
            (SELECT SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END)
             FROM churn_staging),
            0
        ),
        2
    ) AS percentage_of_total_churned
FROM churn_staging
GROUP BY NumOfProducts
ORDER BY churned_customers DESC;

-- Step 5: Result Interpretation
-- number_of_products: The number of bank products held by customers.
-- total_customers: The total number of customers in each product-count group.
-- churned_customers: The number of customers who left the bank in each group.
-- percentage_of_total_churned: The percentage of all churned customers belonging to each product-count group.
-- The first row identifies the product-count group contributing the largest number of churned customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will identify which product-count group contributes the most customers to total churn.
-- Recommendation: Compare the churn count with the group's size and churn rate before prioritizing retention actions. The group contributing the most churned customers may not have the highest churn rate.

-- Business Problem 26: Churn Rate of Active vs Inactive Bank Members

-- Step 1: Business Problem
-- Are inactive bank members more likely to leave than active members?

-- Step 2: Business Objective
-- To compare customer churn rates between active and inactive bank members and determine whether account activity status is associated with customer churn.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: IsActiveMember, Exited

-- Step 4: SQL Query

SELECT
    CASE
        WHEN IsActiveMember = 1 THEN 'Active Members'
        WHEN IsActiveMember = 0 THEN 'Inactive Members'
    END AS activity_status,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY IsActiveMember
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- activity_status: Indicates whether customers are active or inactive members.
-- total_customers: The total number of customers in each activity group.
-- churned_customers: The number of customers who left the bank in each group.
-- retained_customers: The number of customers who stayed with the bank in each group.
-- churn_rate_percentage: The percentage of customers in each activity group who left the bank.
-- Compare the churn rates to determine whether inactive or active members have a higher churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show whether customer churn rates differ between active and inactive members.
-- Recommendation: If inactive members have a higher churn rate, investigate customer engagement and service usage. Consider appropriate engagement initiatives, while remembering that this analysis shows an association and does not prove that inactivity causes churn.

-- Business Problem 27: Percentage of Active and Inactive Customers Who Have Left the Bank

-- Step 1: Business Problem
-- What percentage of active and inactive customers have left the bank?

-- Step 2: Business Objective
-- To calculate the percentage of active and inactive bank members who have churned and compare their churn rates to understand differences in customer retention.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: IsActiveMember, Exited

-- Step 4: SQL Query

SELECT
    CASE
        WHEN IsActiveMember = 1 THEN 'Active Members'
        WHEN IsActiveMember = 0 THEN 'Inactive Members'
    END AS activity_status,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_percentage
FROM churn_staging
GROUP BY IsActiveMember
ORDER BY IsActiveMember DESC;

-- Step 5: Result Interpretation
-- activity_status: Indicates whether customers are active or inactive members.
-- total_customers: The total number of customers in each activity group.
-- churned_customers: The number of customers who left the bank in each group.
-- churn_percentage: The percentage of customers in each activity group who left the bank.
-- Compare churn_percentage for active and inactive members to understand the difference in churn rates.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show what percentage of active and inactive customers have left the bank.
-- Recommendation: If inactive members have a higher churn percentage, investigate their engagement and service usage. Use the results to guide further analysis rather than assuming inactivity directly causes churn.

-- Business Problem 28: Customer Churn by Credit Card Ownership

-- Step 1: Business Problem
-- How does customer churn differ between customers who have a credit card and those who do not?

-- Step 2: Business Objective
-- To compare customer churn rates based on credit card ownership and determine whether retention patterns differ between customers who have a credit card and those who do not.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: HasCrCard, Exited

-- Step 4: SQL Query

SELECT
    CASE
        WHEN HasCrCard = 1 THEN 'Has Credit Card'
        WHEN HasCrCard = 0 THEN 'No Credit Card'
    END AS credit_card_status,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY HasCrCard
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- credit_card_status: Indicates whether customers have a credit card.
-- total_customers: The total number of customers in each credit card group.
-- churned_customers: The number of customers who left the bank in each group.
-- retained_customers: The number of customers who stayed with the bank in each group.
-- churn_rate_percentage: The percentage of customers in each group who left the bank.
-- Compare churn_rate_percentage to identify which credit card group has a higher churn rate.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show whether churn rates differ between customers with and without a credit card.
-- Recommendation: If a meaningful difference appears, investigate other factors such as account activity, age, and number of bank products before proposing targeted retention initiatives. Credit card ownership alone does not establish the cause of churn.

-- Business Problem 29: Churn Rate by Account Activity and Credit Card Ownership

-- Step 1: Business Problem
-- Which combination of account activity and credit card ownership has the highest customer churn rate?

-- Step 2: Business Objective
-- To analyze customer churn across combined groups based on account activity and credit card ownership and identify which combination has the highest churn rate.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: IsActiveMember, HasCrCard, Exited

-- Step 4: SQL Query

SELECT
    CASE
        WHEN IsActiveMember = 1 THEN 'Active'
        WHEN IsActiveMember = 0 THEN 'Inactive'
    END AS activity_status,
    CASE
        WHEN HasCrCard = 1 THEN 'Has Credit Card'
        WHEN HasCrCard = 0 THEN 'No Credit Card'
    END AS credit_card_status,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_staging
GROUP BY IsActiveMember, HasCrCard
ORDER BY churn_rate_percentage DESC;

-- Step 5: Result Interpretation
-- activity_status: Indicates whether customers are active or inactive.
-- credit_card_status: Indicates whether customers have a credit card.
-- total_customers: The total number of customers in each combined group.
-- churned_customers: The number of customers who left the bank in each group.
-- churn_rate_percentage: The percentage of customers in each combined group who left the bank.
-- The first row identifies the combination with the highest churn rate.
-- Review total_customers as well, because a high rate in a small group may be less representative.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show how churn rates differ across combinations of account activity and credit card ownership.
-- Recommendation: Investigate groups with high churn rates and sufficient customer counts. Explore customer engagement and service needs before recommending targeted retention initiatives.

-- Business Problem 30: Activity Status Contributing the Highest Number of Churned Customers

-- Step 1: Business Problem
-- Which customer group contributes the highest number of churned customers based on activity status?

-- Step 2: Business Objective
-- To identify whether active or inactive bank members contribute the largest number of customers who have left the bank and understand where churn is concentrated.

-- Step 3: Required Data
-- Database: bank_churn_project
-- Table: churn_staging
-- Columns: IsActiveMember, Exited

-- Step 4: SQL Query

SELECT
    CASE
        WHEN IsActiveMember = 1 THEN 'Active Members'
        WHEN IsActiveMember = 0 THEN 'Inactive Members'
    END AS activity_status,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(
            (SELECT SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END)
             FROM churn_staging),
            0
        ),
        2
    ) AS percentage_of_total_churned
FROM churn_staging
GROUP BY IsActiveMember
ORDER BY churned_customers DESC;

-- Step 5: Result Interpretation
-- activity_status: Indicates whether customers are active or inactive members.
-- total_customers: The total number of customers in each activity group.
-- churned_customers: The number of customers who left the bank in each group.
-- percentage_of_total_churned: The percentage of all churned customers belonging to each activity group.
-- The first row identifies the activity group contributing the largest number of churned customers.

-- Step 6: Business Insight and Recommendation
-- Insight: The results will show whether active or inactive members contribute the largest share of churned customers.
-- Recommendation: Compare the churn count with each group's total customer count and churn rate before prioritizing retention initiatives. A group with more churned customers does not necessarily have the higher churn rate.
