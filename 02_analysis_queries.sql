-- ================================================
-- HOSPITAL OPERATIONS & REVENUE ANALYSIS
-- File: 02_analysis_queries.sql
-- Description: Analysis queries covering joins,
-- revenue, operations, and patient segmentation
-- ================================================

-- ------------------------------------------------
-- SECTION 1: DATA INTEGRATION (JOINS)
-- ------------------------------------------------

-- Q1: Get all matching records from both tables
-- Returns only patients who have visits (inner join)
SELECT p.*, v.*
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id;

-- Q2: Get all patients including those without visits
-- NULL appears for visit columns where no visit exists
SELECT p.*, v.*
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id;

-- Q3: Get all visits including any without matching patients
-- NULL appears for patient columns where no patient exists
SELECT p.*, v.*
FROM patients p
RIGHT JOIN visits v ON p.patient_id = v.patient_id;

-- Q4: Get all records from both tables
-- SQL Server uses FULL OUTER JOIN instead of OUTER JOIN
SELECT p.*, v.*
FROM patients p
FULL OUTER JOIN visits v ON p.patient_id = v.patient_id;

-- ------------------------------------------------
-- SECTION 2: PATIENT & VISIT INSIGHTS
-- ------------------------------------------------

-- Q5: Show patient name and department for Cardiology visits only
SELECT p.patient_name, v.department
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
WHERE v.department = 'Cardiology';

-- Q6: Display patient name and treatment cost where cost exceeds $5000
SELECT p.patient_name, v.treatment_cost
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
WHERE v.treatment_cost > 5000;

-- Q7: List visits from patients in Calgary only
SELECT p.patient_name, p.city, v.*
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
WHERE p.city = 'Calgary';

-- Q8: Show female patients who visited the hospital
SELECT DISTINCT p.patient_name, p.gender
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
WHERE p.gender = 'Female';

-- Q9: Display all visits handled by Dr. Khan
SELECT *
FROM visits
WHERE doctor_name = 'Dr. Khan';

-- Q10: Show patients aged above 40 who had visits
SELECT p.patient_name, p.age, v.department, v.visit_date
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
WHERE p.age > 40;

-- Q11: Display visits paid using Card
SELECT *
FROM visits
WHERE payment_mode = 'Card';

-- ------------------------------------------------
-- SECTION 3: SORTING & ORDERING
-- ------------------------------------------------

-- Q12: Show patient name and visit date sorted by latest visit first
SELECT p.patient_name, v.visit_date
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
ORDER BY v.visit_date DESC;

-- Q13: Show department and cost ordered by department name
SELECT department, treatment_cost
FROM visits
ORDER BY department ASC;

-- Q14: List all visits sorted by city then treatment cost
SELECT p.city, v.*
FROM visits v
INNER JOIN patients p ON v.patient_id = p.patient_id
ORDER BY p.city, v.treatment_cost;

-- ------------------------------------------------
-- SECTION 4: DATA QUALITY CHECKS
-- ------------------------------------------------

-- Q15: Show patients who have no visits
-- These records indicate potential data gaps
SELECT p.*
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id
WHERE v.visit_id IS NULL;

-- Q16: Display patients whose department is NULL
-- Flags incomplete visit records
SELECT p.*
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id
WHERE v.department IS NULL;

-- Q17: Show all Cardiology patients including those without visits
SELECT p.patient_name, v.department
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id
WHERE v.department = 'Cardiology'
OR v.department IS NULL;

-- Q18: Find patients from Montreal who never visited
SELECT p.*
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id
WHERE p.city = 'Montreal'
AND v.visit_id IS NULL;

-- ------------------------------------------------
-- SECTION 5: AGGREGATIONS & REVENUE ANALYSIS
-- ------------------------------------------------

-- Q19: Count number of visits per patient
SELECT p.patient_name, COUNT(v.visit_id) AS visit_count
FROM patients p
LEFT JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.patient_id, p.patient_name;

-- Q20: Find total treatment cost per patient
SELECT p.patient_name, SUM(v.treatment_cost) AS total_spent
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.patient_id, p.patient_name;

-- Q21: Calculate total revenue per department
SELECT department, SUM(treatment_cost) AS total_revenue
FROM visits
GROUP BY department
ORDER BY total_revenue DESC;

-- Q22: Find number of patients per province who visited
SELECT p.province, COUNT(DISTINCT p.patient_id) AS patient_count
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.province;

-- Q23: Show patients who visited more than once
SELECT p.patient_name, COUNT(v.visit_id) AS visit_count
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(v.visit_id) > 1;

-- Q24: Show doctors who handled more than 2 visits
SELECT doctor_name, COUNT(visit_id) AS total_visits
FROM visits
GROUP BY doctor_name
HAVING COUNT(visit_id) > 2;

-- Q25: Find provinces where total hospital revenue exceeds $12,000
SELECT p.province, SUM(v.treatment_cost) AS total_revenue
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.province
HAVING SUM(v.treatment_cost) > 12000;

-- Q26: Show top 5 most expensive visits
SELECT TOP 5 *
FROM visits
ORDER BY treatment_cost DESC;

-- Q27: Show patient name and total spending sorted by highest spending
SELECT p.patient_name, SUM(v.treatment_cost) AS total_spending
FROM patients p
INNER JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.patient_id, p.patient_name
ORDER BY total_spending DESC;

-- Q28: List doctors whose average treatment cost is above $4000
SELECT doctor_name, AVG(treatment_cost) AS avg_treatment_cost
FROM visits
GROUP BY doctor_name
HAVING AVG(treatment_cost) > 4000;