USE CHURNDB;
SELECT * from telecom_churn_clean LIMIT 10;

/*Baseline churn*/
SELECT 
    Churn,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM telecom_churn_clean), 2) AS churn_pct
FROM telecom_churn_clean
GROUP BY Churn;

/*High-Risk Segment Churn Rate*/
SELECT 
    Churn,
    COUNT(*) AS customer_count,
    ROUND(
        COUNT(*) * 100.0 / (
            SELECT COUNT(*)
            FROM telecom_churn_clean
            WHERE Contract = 'Month-to-month'
              AND tenure <= 6
              AND InternetService = 'Fiber optic'
              AND TechSupport = 'No'
        ), 
        2
    ) AS churn_pct
FROM telecom_churn_clean
WHERE Contract = 'Month-to-month'
  AND tenure <= 6
  AND InternetService = 'Fiber optic'
  AND TechSupport = 'No'
GROUP BY Churn;

/*Churn Multiplier*/
SELECT
    ROUND(
        (
            SELECT COUNT(*) 
            FROM telecom_churn_clean
            WHERE Contract = 'Month-to-month'
              AND tenure <= 6
              AND InternetService = 'Fiber optic'
              AND TechSupport = 'No'
              AND Churn = 'Yes'
        ) * 1.0
        /
        (
            SELECT COUNT(*) 
            FROM telecom_churn_clean
            WHERE Contract = 'Month-to-month'
              AND tenure <= 6
              AND InternetService = 'Fiber optic'
              AND TechSupport = 'No'
        )
        /
        (
            SELECT COUNT(*) * 1.0 
            FROM telecom_churn_clean
            WHERE Churn = 'Yes'
        )
        *
        (SELECT COUNT(*) FROM telecom_churn_clean),
    2
) AS churn_multiplier;

/*Churn Multiplier*/
SELECT
    ROUND(
        (
            SELECT COUNT(*) 
            FROM telecom_churn_clean
            WHERE Contract = 'Month-to-month'
              AND tenure <= 6
              AND InternetService = 'Fiber optic'
              AND TechSupport = 'No'
              AND Churn = 'Yes'
        ) * 1.0
        /
        (
            SELECT COUNT(*) 
            FROM telecom_churn_clean
            WHERE Contract = 'Month-to-month'
              AND tenure <= 6
              AND InternetService = 'Fiber optic'
              AND TechSupport = 'No'
        )
        /
        (
            SELECT COUNT(*) * 1.0 
            FROM telecom_churn_clean
            WHERE Churn = 'Yes'
        )
        *
        (SELECT COUNT(*) FROM telecom_churn_clean),
    2
) AS churn_multiplier;

/*Segment Size*/
SELECT 
    COUNT(*) AS high_risk_customers
FROM telecom_churn_clean
WHERE Contract = 'Month-to-month'
  AND tenure <= 6
  AND InternetService = 'Fiber optic'
  AND TechSupport = 'No';
  
/*Overall revenue at risk*/
SELECT 
    ROUND(SUM(MonthlyCharges), 2) AS total_revenue_at_risk
FROM telecom_churn_clean
WHERE Churn = 'Yes';

/*High-risk segment revenue at risk*/
SELECT 
    ROUND(SUM(MonthlyCharges), 2) AS segment_revenue_at_risk
FROM telecom_churn_clean
WHERE Churn = 'Yes'
  AND Contract = 'Month-to-month'
  AND tenure <= 6
  AND InternetService = 'Fiber optic'
  AND TechSupport = 'No';
  
/*Revenue-at-risk contribution %*/ 
SELECT 
    ROUND(
        (
            SELECT SUM(MonthlyCharges)
            FROM telecom_churn_clean
            WHERE Churn = 'Yes'
              AND Contract = 'Month-to-month'
              AND tenure <= 6
              AND InternetService = 'Fiber optic'
              AND TechSupport = 'No'
        ) * 100.0
        /
        (
            SELECT SUM(MonthlyCharges)
            FROM telecom_churn_clean
            WHERE Churn = 'Yes'
        ),
    2) AS revenue_risk_pct;
    

  
