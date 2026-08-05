# Hospital Readmission Risk Analysis

Predictive analytics and business intelligence project analyzing 8,000 hospital admission records to identify the key drivers of patient readmission and flag high-risk patients — combining Python (EDA + machine learning), SQL (MySQL), and an interactive Power BI dashboard.



![Status](https://img.shields.io/badge/status-complete-brightgreen)




![Python](https://img.shields.io/badge/Python-pandas%20%7C%20scikit--learn-blue)




![SQL](https://img.shields.io/badge/SQL-MySQL-orange)




![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)



---

## Project Overview

Hospital readmissions are costly and often preventable. This project analyzes patient-level admission data to answer three questions:

1. **Who** is most likely to be readmitted?
2. **Which** clinical and administrative factors drive that risk?
3. **Can** a simple model reliably flag high-risk patients?

The analysis moves through four stages: data cleaning and EDA in Python, predictive modeling with scikit-learn, aggregate/window-function analysis in SQL, and a final interactive dashboard in Power BI.

---

## Key Findings

| Finding | Detail |
|---|---|
| **Age is the #1 risk driver** | Readmission rate climbs from 38.75% (ages 18-29) to 96.64% (ages 75+) — correlation of 0.71 with risk score |
| **Insurance type reflects age skew** | Medicare patients average 0.956 risk score vs. 0.673 for Private insurance |
| **Longest stays** | Sepsis (10.76 days), Heart Failure (9.75), and Stroke (9.74) carry the highest resource burden |
| **Follow-up visits alone don't predict risk** | No clear correlation between visit count and readmission — clinical risk factors matter more than contact frequency |
| **Highest-risk segment** | Patients 75+ with Heart Failure — 100% readmission rate in this dataset |

---

## Model Performance

A Logistic Regression classifier was trained on a 70/30 train-test split (5,600 / 2,400 records).

| Metric | Score |
|---|---|
| Accuracy | 0.81 |
| AUC Score | 0.83 |
| Precision (Readmitted) | 0.85 |
| Recall (Readmitted) | 0.93 |
| F1-score (Readmitted) | 0.88 |

The model favors sensitivity (catching readmissions) over specificity, which fits a clinical screening use case — missing a high-risk patient is costlier than a false alarm.

---

## Dashboard

An interactive Power BI dashboard, **"Hospital Readmission Risk Analysis,"** brings the findings together for non-technical stakeholders:

- 6 KPI cards — Total Patients, Readmission Rate, Avg. Length of Stay, Avg. Comorbidities, Avg. Medication Count, Total Readmissions
- Admissions by Region & Top Diagnosis
- Average Length of Stay by Diagnosis
- Follow-up Visits vs. Readmission Risk (scatter)
- Top Diagnoses by Treatment Type
- Monthly Admission & Readmission Trend
- Readmission Rate by Age Group
- Readmission Rate: Age Group × Diagnosis (conditional-formatted heatmap)
- Region / Insurance / Season slicers

![Uploading Hospital Dashboard.png…](<img width="894" height="503" alt="Hospital Dashboard" src="https://github.com/user-attachments/assets/57d981de-cb75-411c-984f-974208269e3a" />)



---

## Tech Stack

| Layer | Tools |
|---|---|
| Data Cleaning & EDA | Python (pandas), Google Colab |
| Predictive Modeling | scikit-learn (Logistic Regression), matplotlib, seaborn |
| Database & Querying | MySQL Workbench (MySQL 8) — 16 queries incl. window functions (RANK, NTILE, cumulative SUM) |
| Dashboard | Microsoft Power BI Desktop |
| Reporting | Word / PDF report, PowerPoint deck |

---

## Repository Structure

hospital-readmission-risk-analysis/
├── README.md
├── data/
│   └── hospital_readmission_dataset.csv
├── notebooks/
│   └── hospital_readmission_analysis.ipynb
├── sql/
│   └── hospital_readmission_queries.sql
├── dashboard/
│   ├── Hospital_Readmission_Dashboard.pbix
│   └── dashboard_screenshot.png
└── reports/
    ├── Hospital_Readmission_Risk_Analysis_Report.pdf
    └── Hospital_Readmission_Risk_Analysis.pptx

---

## Dataset

8,000 hospital admission records, 17 fields, no missing values — demographic (age, gender, region), clinical (diagnosis, comorbidities, length of stay, treatment type), care history (medications, follow-up visits, prior readmissions), and administrative/outcome fields (insurance, discharge disposition, risk score, readmission label).

---

## How to Reproduce

1. **EDA & Modeling:** Open `notebooks/hospital_readmission_analysis.ipynb` in Google Colab or Jupyter, upload `data/hospital_readmission_dataset.csv`, and run all cells.
2. **SQL Analysis:** Import the CSV into MySQL Workbench as `hospital_readmission_dataset`, then run the queries in `sql/hospital_readmission_queries.sql`.
3. **Dashboard:** Open `dashboard/Hospital_Readmission_Dashboard.pbix` in Power BI Desktop and refresh the data source.

---

## Recommendations

- Prioritize discharge planning for patients aged 60+, especially with Heart Failure, Sepsis, or Stroke diagnoses
- Use age and comorbidity count as primary triage signals rather than follow-up visit count alone
- Investigate the Medicare risk gap for care-access or discharge-process issues beyond age effects
- Plan bed/staffing capacity around Sepsis and Heart Failure given their above-average length of stay
- Pilot a targeted intervention for the 75+ / Heart Failure segment — the dataset's highest-risk combination

---

## Contact

**Mohammad Sadique**
Email: mohdsadique0143@gmail.com
GitHub: [github.com/Sadique-Osman](https://github.com/Sadique-Osman)
LinkedIn: [linkedin.com/in/mohammad-sadique-1028ba2a1](https://linkedin.com/in/mohammad-sadique-1028ba2a1)
