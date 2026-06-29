-- ================================================
-- HOSPITAL OPERATIONS & REVENUE ANALYSIS
-- File: 03_data_quality_checks.sql
-- Description: Data quality and validation checks
-- to identify inconsistencies, missing records,
-- and integrity issues before Python validation
-- ================================================

-- ------------------------------------------------
-- CHECK 1: Referential Integrity
-- Visits referencing non-existent patients
-- Expected: No results if data is clean
-- ------------------------------------------------
SELECT v.*
FROM visits v
LEFT JOIN patients p ON v.patient_id = p.patient_id
WHERE p.patient_id IS NULL;

-- ------------------------------------------------
-- CHECK 2: Missing Visit Records
-- Patients with no associated visits
-- These may indicate data entry gaps
-- ------------------------------------------------
SELECT p.*
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id
WHERE v.visit_id IS NULL;

-- ------------------------------------------------
-- CHECK 3: NULL Department Values
-- Visits with missing department information
-- ------------------------------------------------
SELECT *
FROM visits
WHERE department IS NULL;

-- ------------------------------------------------
-- CHECK 4: Invalid Treatment Costs
-- Treatment costs that are zero or negative
-- These would distort revenue calculations
-- ------------------------------------------------
SELECT *
FROM visits
WHERE treatment_cost <= 0;

-- ------------------------------------------------
-- CHECK 5: Duplicate Visit Records
-- Same patient visiting on the same date
-- May indicate duplicate data entry
-- ------------------------------------------------
SELECT patient_id, visit_date, COUNT(*) AS duplicate_count
FROM visits
GROUP BY patient_id, visit_date
HAVING COUNT(*) > 1;

-- ------------------------------------------------
-- CHECK 6: Gender Inconsistencies
-- Validate gender values are standardized
-- Expected values: Male or Female only
-- ------------------------------------------------
SELECT DISTINCT gender
FROM patients;

-- ------------------------------------------------
-- CHECK 7: Department Name Standardization
-- Check for inconsistent department naming
-- e.g. Gynecology vs Gynac
-- ------------------------------------------------
SELECT DISTINCT department
FROM visits
ORDER BY department;

-- ------------------------------------------------
-- CHECK 8: Payment Mode Standardization
-- Validate payment modes are consistent
-- ------------------------------------------------
SELECT DISTINCT payment_mode
FROM visits
ORDER BY payment_mode;

-- ------------------------------------------------
-- CHECK 9: Age Validation
-- Flag patients with unrealistic age values
-- ------------------------------------------------
SELECT *
FROM patients
WHERE age <= 0 OR age > 120;

-- ------------------------------------------------
-- CHECK 10: Summary of Data Quality Issues
-- Count of key issues found across the dataset
-- ------------------------------------------------
SELECT
    'Missing Visits' AS issue_type,
    COUNT(*) AS issue_count
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id
WHERE v.visit_id IS NULL

UNION ALL

SELECT
    'Invalid Treatment Cost' AS issue_type,
    COUNT(*) AS issue_count
FROM visits
WHERE treatment_cost <= 0

UNION ALL

SELECT
    'Duplicate Visit Records' AS issue_type,
    COUNT(*) AS issue_count
FROM (
    SELECT patient_id, visit_date
    FROM visits
    GROUP BY patient_id, visit_date
    HAVING COUNT(*) > 1
) AS duplicates;

-- ------------------------------------------------
-- Correct gender errors identified by Python
-- validation in 05_data_validation.py
-- ------------------------------------------------
UPDATE patients SET gender = 'Male' WHERE patient_id = 11;   -- Benjamin Cote
UPDATE patients SET gender = 'Female' WHERE patient_id = 12; -- Charlotte Morin
UPDATE patients SET gender = 'Male' WHERE patient_id = 13;   -- Lucas Lavoie
UPDATE patients SET gender = 'Female' WHERE patient_id = 14; -- Amelia Ouellet
UPDATE patients SET gender = 'Male' WHERE patient_id = 15;   -- Mason Girard