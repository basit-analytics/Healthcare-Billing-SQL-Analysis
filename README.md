# Hospital Billing & Patient Operations Analysis (SQL Project)

**Tool:** MySQL 8.0
**Dataset:** [Synthetic Healthcare Dataset - Kaggle](link-to-kaggle-dataset)
**Status:** Complete

## Dashboard Preview
![Dashboard](dashboard/dashboard_preview.png)

## Business Question
What is driving hospital billing revenue, which patient segments 
are highest volume, and where are the operational pressure points 
the hospital should focus on?

## Data Quality Notes
- 108 records excluded due to negative billing amounts (0.19%)
- Analysis base: 55,392 clean records
- Hospital and Doctor columns excluded — 39,876 and 40,341 unique 
  values indicate synthetic, non-usable identifiers
- Dataset confirmed synthetic — all dimensions show near-uniform 
  distributions (~16-17% each)

## Key Findings
- Total revenue: **$1.42B** | Avg billing: **$25,539/patient**
- All 6 conditions contribute ~16.3-16.8% of revenue each
- **41% of patients** fall in High billing tier (>$30K, avg $40K) 
  — revenue concentration risk
- Elective admissions generate highest revenue ($477.6M)
- Middle Age (36-55) is the largest patient segment (16,387 patients)
- Abnormal test results present in ~33% of all admissions

## Recommendation
Revenue is heavily concentrated in high-billing patients, creating 
dependency risk. Recommend strategies to grow patient volume in low 
and medium billing tiers to diversify revenue.

## SQL Techniques Demonstrated
- GROUP BY, aggregations (SUM, AVG, MIN, MAX, COUNT)
- CASE WHEN for segmentation (billing tiers, age groups)
- DATEDIFF for length-of-stay analysis
- Window functions: OVER(), PARTITION BY, RANK(), NTILE()
- Running totals with SUM() OVER(ORDER BY)
- CTEs (WITH clause)

## Project Structure
- Module 1 — Revenue Analysis
- Module 2 — Patient Operations
- Module 3 — Outcome Analysis
- Module 4 — Advanced Window Functions

## Limitations
Synthetic dataset built for SQL practice. Findings reflect technique 
demonstration rather than real-world hospital operations.
