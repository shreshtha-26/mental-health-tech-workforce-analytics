# Mental Health in Tech — Workforce Analytics

## Project Overview

This project analyzes how workplace and demographic factors influence mental health treatment-seeking behavior among employees in the tech industry. Using survey data from the OSMI Mental Health in Tech Survey, the analysis combines SQL, Python, Machine Learning, and Power BI to uncover actionable workforce wellness insights and predictive risk patterns.

---

## Business Problem

Mental health challenges in the tech industry can significantly impact employee well-being, productivity, and retention. However, many organizations lack visibility into how workplace factors such as mental health benefits, support programs, anonymity, and work interference influence employees’ likelihood of seeking treatment.

This project identifies the key drivers of treatment-seeking behavior and provides data-backed recommendations to improve workplace support systems and employee wellness outcomes.

---

## Tech Stack

* **SQL (MySQL)** — Data Cleaning & Transformation
* **Python** — EDA, Logistic Regression, Correlation Analysis
* **Pandas / NumPy** — Data Manipulation
* **Matplotlib / Seaborn** — Data Visualization
* **Scikit-learn** — Machine Learning Modeling
* **Power BI** — Interactive Dashboarding
* **Git / GitHub** — Version Control & Portfolio Hosting

---

## Workflow

1. **Dataset Collection**

   * Downloaded Mental Health in Tech Survey dataset from Kaggle

2. **Data Cleaning (SQL)**

   * Standardized age and gender fields
   * Handled null/missing values
   * Bucketed company sizes
   * Created binary analytics flags

3. **Exploratory Data Analysis (Python)**

   * Correlation analysis
   * Feature importance extraction
   * Treatment trend exploration

4. **Predictive Modeling**

   * Built Logistic Regression classifier
   * Evaluated using Accuracy, ROC-AUC, Precision, Recall

5. **Dashboard Development (Power BI)**

   * Designed executive summary dashboard
   * Built predictive insights dashboard
   * Added risk segmentation and recommendations

---

## Dashboard Preview

### Executive Summary Dashboard
![Executive Summary Dashboard](Workforce%20Analysis.png)

### Predictive Insights Dashboard
![Predictive Insights Dashboard](Predictive%20Analysis.png)

---

## Dataset Link

* **Source:** OSMI Mental Health in Tech Survey
* **Kaggle Dataset:** https://www.kaggle.com/datasets/osmi/mental-health-in-tech-survey

---

## Key Insights

* Employees with **family history of mental illness** are significantly more likely to seek treatment.
* Access to **mental health benefits** strongly increases treatment-seeking behavior.
* Awareness of **care options and employer support resources** positively impacts employee wellness outcomes.
* Employees reporting **higher work interference** due to mental health seek treatment at substantially higher rates.
* Workers classified as **High Risk** (family history + no benefits) represent a key intervention group.

---

## Business Recommendations

1. Expand mental health benefits, particularly in smaller/startup organizations
2. Increase awareness of available mental health care resources
3. Promote early intervention and wellness programs
4. Encourage stigma-free workplace mental health discussions
5. Implement targeted support strategies for high-risk employee segments

---

## Model Performance

| Metric    | Score |
| --------- | ----- |
| Accuracy  | 67.7% |
| ROC-AUC   | 0.72  |
| Precision | 74.0% |
| Recall    | 64.0% |

---

## Author

**Shreshtha Sil**
Aspiring Data Analyst | SQL • Python • Power BI • Machine Learning
