-- ============================================================================
-- Telecom Customer Churn Business Queries (PostgreSQL)
-- ============================================================================

-- Q1: Overall Churn Rate & Monthly Revenue at Risk
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(AVG(CASE WHEN churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN monthlycharges ELSE 0 END), 2) AS monthly_revenue_at_risk
FROM telco_churn;

-- Q2: Churn Rate by Contract Type
SELECT
    contract,
    COUNT(*) AS customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(AVG(CASE WHEN churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100, 2) AS churn_rate_pct
FROM telco_churn
GROUP BY contract
ORDER BY churn_rate_pct DESC;

-- Q3: Churn Rate by Tenure Cohort
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END AS tenure_group,
    COUNT(*) AS customers,
    ROUND(AVG(CASE WHEN churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charge
FROM telco_churn
GROUP BY 1
ORDER BY churn_rate_pct DESC;

-- Q4: High-Risk Segment Identification (Month-to-month + Fiber Optic + Electronic Check)
SELECT
    COUNT(*) AS high_risk_customers,
    ROUND(AVG(CASE WHEN churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100, 2) AS segment_churn_rate_pct,
    ROUND(SUM(monthlycharges), 2) AS segment_monthly_revenue
FROM telco_churn
WHERE contract = 'Month-to-month'
  AND internetservice = 'Fiber optic'
  AND paymentmethod = 'Electronic check';
