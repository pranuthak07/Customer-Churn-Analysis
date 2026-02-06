-- Total customers & churn rate
SELECT 
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS churn_rate_percent
FROM telecom_churn;

-- Churn by contract type
SELECT Contract,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS churn_rate_percent
FROM telecom_churn
GROUP BY Contract;

-- Churn by internet service
SELECT InternetService,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS churn_rate_percent
FROM telecom_churn
GROUP BY InternetService;

-- Revenue lost due to churn
SELECT ROUND(SUM(MonthlyCharges),2) AS monthly_revenue_lost
FROM telecom_churn
WHERE Churn='Yes';

-- High risk customers
SELECT customerID, tenure, MonthlyCharges
FROM telecom_churn
WHERE tenure < 12 AND MonthlyCharges > 70 AND Churn='Yes';
