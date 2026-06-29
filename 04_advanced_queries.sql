-- ================================================
-- HOSPITAL OPERATIONS & REVENUE ANALYSIS
-- File: 04_advanced_queries.sql
-- Description: Advanced SQL queries using CTEs
-- and window functions for deeper analysis
-- ================================================

-- ------------------------------------------------
-- QUERY 1: Rank departments by total revenue
-- Uses CTE to calculate revenue then RANK()
-- to order departments from highest to lowest
-- ------------------------------------------------
WITH DepartmentRevenue AS (
    SELECT 
        department,
        SUM(treatment_cost) AS total_revenue
    FROM visits
    GROUP BY department
)
SELECT 
    department,
    total_revenue,
    RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank
FROM DepartmentRevenue;

-- ------------------------------------------------
-- QUERY 2: Running total of revenue over time
-- Shows cumulative revenue as visits progress
-- Uses SUM() as a window function with ORDER BY
-- ------------------------------------------------
SELECT 
    visit_id,
    visit_date,
    department,
    treatment_cost,
    SUM(treatment_cost) OVER (ORDER BY visit_date, visit_id) AS running_total_revenue
FROM visits
ORDER BY visit_date, visit_id;

-- ------------------------------------------------
-- QUERY 3: Rank patients by total spending
-- Uses CTE to aggregate then DENSE_RANK()
-- DENSE_RANK avoids gaps when scores are tied
-- ------------------------------------------------
WITH PatientSpending AS (
    SELECT 
        p.patient_name,
        p.city,
        p.province,
        SUM(v.treatment_cost) AS total_spending
    FROM patients p
    INNER JOIN visits v ON p.patient_id = v.patient_id
    GROUP BY p.patient_id, p.patient_name, p.city, p.province
)
SELECT 
    patient_name,
    city,
    province,
    total_spending,
    DENSE_RANK() OVER (ORDER BY total_spending DESC) AS spending_rank
FROM PatientSpending;

-- ------------------------------------------------
-- QUERY 4: Each patient's visit number over time
-- ROW_NUMBER() assigns sequential visit numbers
-- partitioned per patient ordered by visit date
-- ------------------------------------------------
SELECT 
    p.patient_name,
    v.visit_date,
    v.department,
    v.treatment_cost,
    ROW_NUMBER() OVER (
        PARTITION BY v.patient_id 
        ORDER BY v.visit_date
    ) AS visit_number
FROM visits v
INNER JOIN patients p ON v.patient_id = p.patient_id;

-- ------------------------------------------------
-- QUERY 5: Revenue contribution by department
-- CTE calculates total revenue across all visits
-- then each department's percentage is derived
-- ------------------------------------------------
WITH TotalRevenue AS (
    SELECT SUM(treatment_cost) AS grand_total
    FROM visits
),
DepartmentRevenue AS (
    SELECT 
        department,
        SUM(treatment_cost) AS dept_total
    FROM visits
    GROUP BY department
)
SELECT 
    d.department,
    d.dept_total,
    t.grand_total,
    ROUND((d.dept_total / t.grand_total) * 100, 2) AS revenue_percentage
FROM DepartmentRevenue d
CROSS JOIN TotalRevenue t
ORDER BY revenue_percentage DESC;

-- ------------------------------------------------
-- QUERY 6: Compare each visit cost to department
-- average using AVG() as a window function
-- Flags visits that are above average cost
-- ------------------------------------------------
SELECT 
    v.visit_id,
    p.patient_name,
    v.department,
    v.treatment_cost,
    ROUND(AVG(v.treatment_cost) OVER (
        PARTITION BY v.department
    ), 2) AS avg_dept_cost,
    CASE 
        WHEN v.treatment_cost > AVG(v.treatment_cost) OVER (
            PARTITION BY v.department
        ) THEN 'Above Average'
        ELSE 'At or Below Average'
    END AS cost_flag
FROM visits v
INNER JOIN patients p ON v.patient_id = p.patient_id
ORDER BY v.department, v.treatment_cost DESC;