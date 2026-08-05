select * from hospital_readmission_dataset

-- =====================================================================
-- Hospital Readmission Dataset - SQL Analysis Queries
-- Database: PostgreSQL 18
-- Author: Mohammad Sadique (Osman)
-- =====================================================================

-- 1. Overall readmission rate (baseline metric)
SELECT
    COUNT(*) AS total_patients,
    SUM(label) AS total_readmissions,
    ROUND(AVG(label), 3) AS overall_readmission_rate
FROM hospital_readmission_dataset;


-- 2. Readmission rate by primary diagnosis, ranked highest to lowest
SELECT
    primary_diagnosis,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS readmission_rate,
    RANK() OVER (ORDER BY AVG(label) DESC) AS risk_rank
FROM hospital_readmission_dataset
GROUP BY primary_diagnosis
ORDER BY readmission_rate DESC;


-- 3. Readmission rate by insurance type
SELECT
    insurance_type,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS readmission_rate,
    ROUND(AVG(readmission_risk_score), 3) AS avg_risk_score
FROM hospital_readmission_dataset
GROUP BY insurance_type
ORDER BY readmission_rate DESC;


-- 4. Average length of stay by diagnosis (sorted descending)
SELECT
    primary_diagnosis,
    ROUND(AVG(length_of_stay), 2) AS avg_length_of_stay,
    MIN(length_of_stay) AS min_stay,
    MAX(length_of_stay) AS max_stay
FROM hospital_readmission_dataset
GROUP BY primary_diagnosis
ORDER BY avg_length_of_stay DESC;


-- 5. High-risk patient segment: elderly, high comorbidities, prior readmissions
SELECT
    insurance_type,
    COUNT(*) AS high_risk_patients,
    ROUND(AVG(readmission_risk_score), 2) AS avg_risk_score,
    ROUND(AVG(label), 3) AS readmission_rate
FROM hospital_readmission_dataset
WHERE age > 65
  AND comorbidities_count >= 5
  AND prev_readmissions >= 2
GROUP BY insurance_type
ORDER BY high_risk_patients DESC;


-- 6. Monthly admission and readmission trend
SELECT
    date_format(admission_date,'%y-%m-01')as month,
    COUNT(*) AS total_admissions,
    SUM(label) AS total_readmissions,
    ROUND(AVG(label), 3) AS monthly_readmission_rate
FROM hospital_readmission_dataset
GROUP BY month
ORDER BY month;


-- 7. Readmission rate by season
SELECT
    season,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS readmission_rate
FROM hospital_readmission_dataset
GROUP BY season
ORDER BY readmission_rate DESC;


-- 8. Age group segmentation and readmission rate (CASE-based bucketing)
SELECT
    CASE
        WHEN age < 30 THEN '18-29'
        WHEN age BETWEEN 30 AND 44 THEN '30-44'
        WHEN age BETWEEN 45 AND 59 THEN '45-59'
        WHEN age BETWEEN 60 AND 74 THEN '60-74'
        ELSE '75+'
    END AS age_group,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS readmission_rate,
    ROUND(AVG(readmission_risk_score), 3) AS avg_risk_score
FROM hospital_readmission_dataset
GROUP BY age_group
ORDER BY age_group;


-- 9. Treatment type effectiveness: readmission rate and avg stay
SELECT
    treatment_type,
    COUNT(*) AS patient_count,
    ROUND(AVG(length_of_stay), 2) AS avg_length_of_stay,
    ROUND(AVG(label), 3) AS readmission_rate
FROM hospital_readmission_dataset
GROUP BY treatment_type
ORDER BY readmission_rate DESC;


-- 10. Regional comparison: patient volume, risk score, and readmission rate
SELECT
    region,
    COUNT(*) AS patient_count,
    ROUND(AVG(readmission_risk_score), 3) AS avg_risk_score,
    ROUND(AVG(label), 3) AS readmission_rate
FROM hospital_readmission_dataset
GROUP BY region
ORDER BY readmission_rate DESC;


-- 11. Discharge disposition vs readmission outcome
SELECT
    discharge_disposition,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS readmission_rate,
    ROUND(AVG(followup_visits_last_year), 2) AS avg_followup_visits
FROM hospital_readmission_dataset
GROUP BY discharge_disposition
ORDER BY readmission_rate DESC;


-- 12. Top 10 diagnosis + insurance combinations by readmission rate
--     (minimum 20 patients to avoid noisy small-sample groups)
SELECT
    primary_diagnosis,
    insurance_type,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS readmission_rate
FROM hospital_readmission_dataset
GROUP BY primary_diagnosis, insurance_type
HAVING COUNT(*) >= 20
ORDER BY readmission_rate DESC
LIMIT 10;


-- 13. Patients with prior readmissions: how much prior history predicts label
SELECT
    prev_readmissions,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS current_readmission_rate
FROM hospital_readmission_dataset
GROUP BY prev_readmissions
ORDER BY prev_readmissions;


-- 14. Running cumulative readmission count over time (window function)
SELECT
    admission_date,
    label,
    SUM(label) OVER (ORDER BY admission_date
                      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_readmissions
FROM hospital_readmission_dataset
ORDER BY admission_date
LIMIT 100;


-- 15. Diagnosis-level risk score percentile ranking (window function: NTILE)
SELECT
    patient_id,
    primary_diagnosis,
    readmission_risk_score,
    NTILE(4) OVER (PARTITION BY primary_diagnosis ORDER BY readmission_risk_score DESC) AS risk_quartile
FROM hospital_readmission_dataset
ORDER BY primary_diagnosis, risk_quartile;


-- 16. (Bonus) Comorbidity count vs readmission rate correlation view
SELECT
    comorbidities_count,
    COUNT(*) AS patient_count,
    ROUND(AVG(label), 3) AS readmission_rate,
    ROUND(AVG(length_of_stay), 2) AS avg_length_of_stay
FROM hospital_readmission_dataset
GROUP BY comorbidities_count
ORDER BY comorbidities_count;