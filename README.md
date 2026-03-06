# Telecom Customer Churn & Revenue Risk Analysis

## Overview
This project analyzes telecom customer churn to identify the primary drivers of customer attrition, quantify revenue exposure, and evaluate potential retention strategies. The analysis integrates **SQL-based data validation**, **Python exploratory data analysis**, and an **interactive Power BI dashboard** to translate customer churn patterns into actionable business insights.

The dashboard is designed to support business stakeholders in understanding churn behavior, prioritizing high-risk customer segments, and evaluating the financial impact of targeted retention initiatives.

---

## Business Problem
Customer churn represents a significant challenge for subscription-based businesses such as telecom providers. High churn rates lead to recurring revenue loss, increased customer acquisition costs, and reduced long-term customer value.

This project addresses the following questions:

- What factors are driving customer churn?
- Which customer segments are most likely to churn?
- How much revenue is currently exposed to churn risk?
- What is the potential financial impact of targeted retention strategies?

---

## Methodology

### 1. Data Validation (SQL)
- Data quality checks for missing and inconsistent values
- Validation of revenue and tenure fields
- Basic transformations for analytical readiness

### 2. Exploratory Data Analysis (Python)
- Distribution analysis of customer attributes
- Churn pattern exploration across service features
- Identification of potential churn drivers

### 3. Business Intelligence & Visualization (Power BI)
- Development of interactive dashboards
- KPI design focused on churn exposure and revenue impact
- Rule-based customer risk segmentation
- Retention scenario simulation

---

## Dashboard Structure

### Executive Summary
Provides a portfolio-level view of churn performance and revenue stability.

Key metrics:
- Overall Churn Rate
- Revenue Volatility Rate
- Early Tenure Churn Rate
- Average Revenue of Churned Customers
- Revenue Risk Concentration

---

### Churn Drivers
Analyzes the primary factors influencing customer churn.

Key insights:
- Contract risk lift across subscription types
- Impact of technical support availability on churn
- Tenure-based churn distribution
- Contribution of major drivers to total churn

---

### Risk Segmentation
Identifies high-risk customer groups using rule-based behavioral segmentation.

High-risk customers are characterized by:
- Month-to-month contracts
- Short tenure (<12 months)
- Lack of technical support services

This page highlights the concentration of revenue exposure within high-risk customer segments.

---

### Revenue & Retention Impact
Simulates potential retention strategies and estimates their impact on revenue recovery.

Key outputs:
- Estimated customers retained through intervention
- Revenue saved from reduced churn
- Projected churn rate after retention strategies

---

## Key Insights
- Month-to-month contract customers show significantly higher churn compared to long-term contracts.
- Early-tenure customers represent the most volatile stage of the customer lifecycle.
- A significant share of revenue at risk is concentrated within identifiable high-risk customer groups.
- Targeted retention strategies focused on these segments can substantially reduce revenue loss.

---

## Technology Stack

| Tool | Purpose |
|-----|------|
| SQL | Data validation and transformation |
| Python | Exploratory data analysis |
| Power BI | Dashboard development and business intelligence |
| DAX | KPI creation and analytical measures |

---

## Repository Structure

```
telecom-churn-analysis
│
├── data
│   └── telecom_customer_dataset.csv
│
├── sql
│   └── data_validation_queries.sql
│
├── python
│   └── churn_exploratory_analysis.ipynb
│
├── dashboard
│   └── telecom_churn_dashboard.pbix
│
└── README.md
```

---

## Skills Demonstrated
- Data validation and cleaning using SQL
- Exploratory data analysis in Python
- KPI design and metric development using DAX
- Business-focused dashboard design in Power BI
- Translating analytical insights into business recommendations

---

## Potential Enhancements
Future extensions for this project may include:

- Predictive churn modeling using machine learning
- Customer lifetime value (CLTV) analysis
- Automated churn monitoring dashboards
- Cohort-based churn analysis

---

## Author
Data Analyst specializing in **data analysis, business intelligence, and dashboard development**, with experience transforming raw datasets into actionable insights using **SQL, Python, and Power BI**.
