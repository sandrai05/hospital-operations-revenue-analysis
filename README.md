# Hospital Operations & Revenue Analysis

A end-to-end data analytics project analyzing patient visit patterns, revenue performance, and operational efficiency across a simulated Canadian hospital environment. Built using SQL Server, Python, and Power BI.

---

## Tools & Technologies

- **SQL Server** — table creation, data insertion, joins, aggregations, CTEs, window functions
- **Python (pandas)** — data validation and quality checks
- **Power BI** — interactive dashboard and data visualization

---

## Project Structure

```
HospitalOperations/
├── 01_create_and_insert.sql
├── 02_analysis_queries.sql
├── 03_data_quality_checks.sql
├── 04_advanced_queries.sql
├── 05_data_validation.py
├── hospital_operations_dashboard.pbix
└── 
    ├── 01_python_validation_summary.png
    ├── 02_revenue_by_department.png
    ├── 03_page1_revenue_overview.png
    ├── 04_page2_patient_analysis.png
    ├── 05_page3_operational_insights.png
    └── 06_advanced_sql_revenue_contribution.png
```

---

## Dataset

Two related tables were created directly in SQL Server:

**Patients Table:** 15 Canadian patients with demographic details including name, gender, age, city, province, and blood group.

**Visits Table:** 20 hospital visits linked to patients via foreign key, capturing department, doctor, treatment cost, payment mode, and visit date.

---

## What Was Built

### 1. Database Setup & Data Integration

Created relational tables with referential integrity enforced through a foreign key constraint. Demonstrated all four join types: inner, left, right, and full outer join. A deliberate referential integrity violation was introduced and caught during setup to demonstrate data quality awareness.

### 2. Analysis Queries (28 total)

Covered patient and visit insights, revenue analysis, operational patterns, sorting and ordering, and segmentation. Key findings:

- Cardiology is the highest revenue-generating department at over $20K
- Nova Scotia and Alberta lead revenue by province
- Dr. Lee handled the highest number of visits
- A small number of patients account for disproportionate total spending

### 3. Data Quality Checks

SQL-based validation checks were run to identify:

- Referential integrity violations
- Missing or NULL values
- Duplicate records
- Invalid treatment costs
- Department and payment mode standardization

### 4. Python Validation

A pandas-based validation script cross-referenced patient names against recorded gender values, surfacing 5 gender mismatches that SQL alone could not detect. Additional checks confirmed no missing values, no duplicates, no invalid costs, and identified 4 patients with no associated visits.

![Python Validation Summary](01_python_validation_summary.png)

Identified issues were corrected in SQL Server before proceeding to visualization.

### 5. Advanced SQL (CTEs & Window Functions)

Six advanced queries were written demonstrating:

- `RANK()` and `DENSE_RANK()` for department and patient revenue ranking
- Running totals using `SUM()` as a window function
- `ROW_NUMBER()` partitioned by patient to track visit sequences
- Revenue contribution percentages using nested CTEs and `CROSS JOIN`
- `AVG()` as a window function to flag above-average visit costs by department

![Advanced SQL Revenue Contribution](06_advanced_sql_revenue_contribution.png)

### 6. Power BI Dashboard

Three-page interactive dashboard built on the cleaned SQL Server data.

**Page 1: Revenue Overview**

![Revenue Overview](03_page1_revenue_overview.png)

**Page 2: Patient Analysis**

![Patient Analysis](04_page2_patient_analysis.png)

**Page 3: Operational Insights**

![Operational Insights](05_page3_operational_insights.png)

---

## Key Insights

- Cardiology generates the most revenue, accounting for the largest share of total hospital income
- A small cohort of high-value patients drives a disproportionate share of total spending, presenting retention and engagement opportunities
- Nova Scotia leads all provinces in total revenue despite fewer patients, driven by high-cost Neurology visits
- 4 patients have no recorded visits, indicating potential data entry gaps or inactive records
- Card is the most common payment mode, followed by Debit and Cash

---

## Recommendations

- Prioritize resource allocation toward Cardiology and Neurology given their revenue contribution
- Implement data entry validation to prevent patients being registered without associated visits
- Standardize gender data entry at the point of registration to prevent downstream reporting errors
- Monitor high-value patients for retention and continuity of care opportunities
