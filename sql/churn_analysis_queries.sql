/*
===============================================================================
PROJECT : Telco Customer Churn Analysis
FILE    : churn_analysis_queries.sql
DATABASE: churn_analysis
TABLE   : churn

PURPOSE
-------
A portfolio-ready collection of MySQL queries used to explore customer churn,
understand customer segments, examine service usage and charges, and identify
business opportunities.

HOW TO USE
----------
1. Import the dataset into MySQL and make sure the table is named `churn`.
2. Select the correct database below.
3. Run the queries section by section.
4. The script assumes the standard Telco Customer Churn column names.
5. Written for MySQL 8.0 or later.

IMPORTANT DATA NOTES
--------------------
- `Churn` contains values such as 'Yes' and 'No'.
- `SeniorCitizen` is commonly stored as 0 or 1.
- `TotalCharges` may be numeric or text, depending on how the CSV was imported.
  Queries that calculate TotalCharges convert blank strings safely to NULL.
- This script does not modify, update, or delete source data.
===============================================================================
*/

USE churn_analysis;


/*=============================================================================
  SECTION 01 - DATA UNDERSTANDING & DATA QUALITY
=============================================================================*/

-- Q01. Check the total number of records in the dataset.
SELECT
    COUNT(*) AS total_records
FROM churn;


-- Q02. Check the number of unique customers.
SELECT
    COUNT(DISTINCT customerID) AS unique_customers
FROM churn;


-- Q03. Check whether duplicate customer IDs exist.
SELECT
    customerID,
    COUNT(*) AS record_count
FROM churn
GROUP BY customerID
HAVING COUNT(*) > 1;


-- Q04. Review the number of missing or blank values in important columns.
SELECT
    SUM(customerID IS NULL OR TRIM(customerID) = '') AS missing_customer_id,
    SUM(Churn IS NULL OR TRIM(Churn) = '') AS missing_churn,
    SUM(Contract IS NULL OR TRIM(Contract) = '') AS missing_contract,
    SUM(InternetService IS NULL OR TRIM(InternetService) = '') AS missing_internet_service,
    SUM(MonthlyCharges IS NULL) AS missing_monthly_charges,
    SUM(TotalCharges IS NULL OR TRIM(CAST(TotalCharges AS CHAR)) = '') AS missing_total_charges
FROM churn;


-- Q05. Display the distinct values available in the Churn column.
SELECT DISTINCT
    Churn
FROM churn
ORDER BY Churn;


/*=============================================================================
  SECTION 02 - OVERALL CUSTOMER CHURN ANALYSIS
=============================================================================*/

-- Q06. Calculate total customers, churned customers, and retained customers.
SELECT
    COUNT(DISTINCT customerID) AS total_customers,
    COUNT(DISTINCT CASE WHEN Churn = 'Yes' THEN customerID END) AS churned_customers,
    COUNT(DISTINCT CASE WHEN Churn = 'No' THEN customerID END) AS retained_customers
FROM churn;


-- Q07. Calculate the overall churn rate and retention rate.
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS retention_rate_percentage
FROM churn;


-- Q08. Compare churned and retained customers.
SELECT
    Churn,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM churn), 2) AS percentage_of_customers
FROM churn
GROUP BY Churn
ORDER BY customer_count DESC;


/*=============================================================================
  SECTION 03 - CUSTOMER DEMOGRAPHICS
=============================================================================*/

-- Q09. Analyse churn by gender.
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY gender
ORDER BY churn_rate_percentage DESC;


-- Q10. Analyse churn among senior and non-senior citizens.
SELECT
    CASE
        WHEN SeniorCitizen = 1 THEN 'Senior Citizen'
        WHEN SeniorCitizen = 0 THEN 'Non-Senior Citizen'
        ELSE 'Unknown'
    END AS customer_type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY customer_type
ORDER BY churn_rate_percentage DESC;


-- Q11. Analyse churn by partner status.
SELECT
    Partner,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY Partner
ORDER BY churn_rate_percentage DESC;


-- Q12. Analyse churn by dependent status.
SELECT
    Dependents,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY Dependents
ORDER BY churn_rate_percentage DESC;


/*=============================================================================
  SECTION 04 - CONTRACT, INTERNET & PAYMENT ANALYSIS
=============================================================================*/

-- Q13. Which contract type has the highest churn rate?
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;


-- Q14. Analyse churn by internet service type.
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY InternetService
ORDER BY churn_rate_percentage DESC;


-- Q15. Which payment method has the highest churn rate?
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY PaymentMethod
ORDER BY churn_rate_percentage DESC;


-- Q16. Compare churn across contract and internet service combinations.
SELECT
    Contract,
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY Contract, InternetService
ORDER BY churn_rate_percentage DESC;


-- Q17. Compare churn across contract and payment method combinations.
SELECT
    Contract,
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY Contract, PaymentMethod
ORDER BY churn_rate_percentage DESC;


/*=============================================================================
  SECTION 05 - SERVICE USAGE ANALYSIS
=============================================================================*/

-- Q18. Analyse churn by online security subscription.
SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY OnlineSecurity
ORDER BY churn_rate_percentage DESC;


-- Q19. Analyse churn by technical support subscription.
SELECT
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY TechSupport
ORDER BY churn_rate_percentage DESC;


-- Q20. Compare churn by online backup subscription.
SELECT
    OnlineBackup,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY OnlineBackup
ORDER BY churn_rate_percentage DESC;


-- Q21. Compare churn by device protection subscription.
SELECT
    DeviceProtection,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY DeviceProtection
ORDER BY churn_rate_percentage DESC;


-- Q22. Compare churn by phone service availability.
SELECT
    PhoneService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY PhoneService
ORDER BY churn_rate_percentage DESC;


-- Q23. Compare churn by multiple-line subscription.
SELECT
    MultipleLines,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY MultipleLines
ORDER BY churn_rate_percentage DESC;


/*=============================================================================
  SECTION 06 - TENURE ANALYSIS
=============================================================================*/

-- Q24. Calculate average, minimum, and maximum tenure by churn status.
SELECT
    Churn,
    ROUND(AVG(tenure), 2) AS average_tenure_months,
    MIN(tenure) AS minimum_tenure_months,
    MAX(tenure) AS maximum_tenure_months
FROM churn
GROUP BY Churn;


-- Q25. Group customers into tenure bands and count customers in each band.
SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
        WHEN tenure BETWEEN 49 AND 60 THEN '49-60 Months'
        WHEN tenure BETWEEN 61 AND 72 THEN '61-72 Months'
        ELSE 'Unknown'
    END AS tenure_group,
    COUNT(*) AS total_customers
FROM churn
GROUP BY tenure_group
ORDER BY
    CASE tenure_group
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        WHEN '49-60 Months' THEN 4
        WHEN '61-72 Months' THEN 5
        ELSE 6
    END;


-- Q26. Calculate churn rate for each tenure band.
SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
        WHEN tenure BETWEEN 49 AND 60 THEN '49-60 Months'
        WHEN tenure BETWEEN 61 AND 72 THEN '61-72 Months'
        ELSE 'Unknown'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY tenure_group
ORDER BY
    CASE tenure_group
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        WHEN '49-60 Months' THEN 4
        WHEN '61-72 Months' THEN 5
        ELSE 6
    END;


-- Q27. Compare average tenure across contract types.
SELECT
    Contract,
    ROUND(AVG(tenure), 2) AS average_tenure_months,
    COUNT(*) AS total_customers
FROM churn
GROUP BY Contract
ORDER BY average_tenure_months DESC;


/*=============================================================================
  SECTION 07 - FINANCIAL ANALYSIS
=============================================================================*/

-- Q28. Compare average monthly charges for churned and retained customers.
SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges,
    ROUND(MIN(MonthlyCharges), 2) AS minimum_monthly_charges,
    ROUND(MAX(MonthlyCharges), 2) AS maximum_monthly_charges
FROM churn
GROUP BY Churn;


-- Q29. Compare average total customer charges by churn status.
-- CAST + NULLIF safely handles blank TotalCharges values if the column is text.
SELECT
    Churn,
    ROUND(AVG(CAST(NULLIF(TRIM(CAST(TotalCharges AS CHAR)), '') AS DECIMAL(12,2))), 2)
        AS average_total_charges
FROM churn
GROUP BY Churn;


-- Q30. Calculate monthly charge statistics by contract type.
SELECT
    Contract,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges,
    ROUND(SUM(MonthlyCharges), 2) AS combined_monthly_charges
FROM churn
GROUP BY Contract
ORDER BY average_monthly_charges DESC;


-- Q31. Calculate total customer charges by contract type.
SELECT
    Contract,
    ROUND(
        SUM(CAST(NULLIF(TRIM(CAST(TotalCharges AS CHAR)), '') AS DECIMAL(12,2))),
        2
    ) AS total_customer_charges
FROM churn
GROUP BY Contract
ORDER BY total_customer_charges DESC;


-- Q32. Find the 10 customers with the highest monthly charges.
SELECT
    customerID,
    Contract,
    InternetService,
    MonthlyCharges,
    Churn
FROM churn
ORDER BY MonthlyCharges DESC
LIMIT 10;


-- Q33. Find the 10 customers with the highest accumulated TotalCharges.
SELECT
    customerID,
    Contract,
    tenure,
    CAST(NULLIF(TRIM(CAST(TotalCharges AS CHAR)), '') AS DECIMAL(12,2)) AS total_charges,
    Churn
FROM churn
WHERE NULLIF(TRIM(CAST(TotalCharges AS CHAR)), '') IS NOT NULL
ORDER BY total_charges DESC
LIMIT 10;


/*=============================================================================
  SECTION 08 - CUSTOMER SEGMENTATION & ADVANCED BUSINESS QUESTIONS
=============================================================================*/

-- Q34. Identify the contract, internet service, and payment method segment
--      with the highest churn rate.
SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY Contract, InternetService, PaymentMethod
HAVING COUNT(*) >= 10
ORDER BY churn_rate_percentage DESC, total_customers DESC;


-- Q35. Find the customer segment with the highest average monthly charges.
SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM churn
GROUP BY Contract, InternetService, PaymentMethod
HAVING COUNT(*) >= 10
ORDER BY average_monthly_charges DESC
LIMIT 10;


-- Q36. Rank contract types by churn rate.
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage,
    RANK() OVER (
        ORDER BY
            1.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) DESC
    ) AS churn_rate_rank
FROM churn
GROUP BY Contract;


-- Q37. Identify customer groups whose churn rate is above the overall churn rate.
WITH overall AS (
    SELECT
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) AS overall_churn_rate
    FROM churn
),
segment_rates AS (
    SELECT
        InternetService,
        Contract,
        COUNT(*) AS total_customers,
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) AS segment_churn_rate
    FROM churn
    GROUP BY InternetService, Contract
)
SELECT
    s.InternetService,
    s.Contract,
    s.total_customers,
    ROUND(100 * s.segment_churn_rate, 2) AS segment_churn_rate_percentage,
    ROUND(100 * o.overall_churn_rate, 2) AS overall_churn_rate_percentage
FROM segment_rates AS s
CROSS JOIN overall AS o
WHERE s.segment_churn_rate > o.overall_churn_rate
ORDER BY s.segment_churn_rate DESC;


-- Q38. Compare churn rate by payment method and contract type.
SELECT
    PaymentMethod,
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY PaymentMethod, Contract
ORDER BY churn_rate_percentage DESC;


-- Q39. Summarise customer count, churn count, and average charges by internet service.
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM churn
GROUP BY InternetService
ORDER BY churn_rate_percentage DESC;


-- Q40. Create a concise executive summary of the dataset.
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100, 2)
        AS overall_churn_rate_percentage,
    ROUND(AVG(tenure), 2) AS average_tenure_months,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM churn;


/*=============================================================================
  END OF SCRIPT

  Notes:
  - Run queries individually or section by section.
  - Query results depend on the contents and data types of your imported table.
  - Churn rate describes the proportion of customers in a segment who churned;
    it is not the same as the segment's share of all churned customers.
=============================================================================*/
