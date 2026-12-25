# Telecom Customer Churn & Retention Analysis

## Project Overview
Exploratory Data Analysis (EDA) and SQL business analytics project analyzing **7,043 telecom customer records** to identify high-risk churn segments, quantify monthly revenue at risk, and design actionable retention strategies.

## Key Findings (Verified from Dataset)
| Metric | Value |
| :--- | :--- |
| **Total Customers Analyzed** | 7,043 |
| **Churned Customers** | 2,069 |
| **Overall Churn Rate** | 29.38% |
| **Monthly Revenue at Risk** | $168,548.16 |
| **Month-to-Month Churn Rate** | 46.76% (vs. 3.54% on Two-Year contracts) |
| **Electronic Check Churn Rate** | 35.26% |

## Actionable Retention Recommendations
1. **Contract Migration Offers:** Target month-to-month users with <12 months tenure using discounted 1-year upgrade incentives.
2. **Auto-Pay Incentives:** Encourage electronic-check payers to migrate to automatic credit card or bank transfer billing.
3. **Fiber Optic Support Bundling:** Include complimentary tech support during the first 6 months for high-ARPU Fiber Optic subscribers.

## Repository Structure
- `data/telco_customer_churn.csv` — Customer subscription dataset (7,043 rows).
- `notebooks/customer_churn_eda.ipynb` — Structured Jupyter Notebook for interactive EDA.
- `scripts/churn_analysis.py` — Standalone Python analysis script.
- `sql/churn_business_queries.sql` — PostgreSQL queries for churn cohorts and revenue at risk.
- `visuals/` — Publication-ready Seaborn/Matplotlib charts.

## Resume Bullet Points
- Performed end-to-end Exploratory Data Analysis (EDA) on **7,043 telecom customer records** using Python (Pandas, NumPy, Matplotlib, Seaborn), uncovering a **29.4% overall churn rate** and **$168,548 in monthly revenue at risk**.
- Identified **Month-to-Month contracts (46.8% churn)** and **Electronic Check users (35.3% churn)** as primary attrition drivers via SQL cohort analysis and visual storytelling.
- Proposed targeted retention strategies (annual contract incentives and auto-pay migration) documented in a reproducible Jupyter Notebook and GitHub portfolio.
