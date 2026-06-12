USE healthcare_db;

DROP TABLE IF EXISTS healthcare_dataset;

CREATE TABLE healthcare_dataset (
    `Name` VARCHAR(50),
    `Age` INT,
    `Gender` VARCHAR(10),
    `Blood Type` VARCHAR(5),
    `Medical Condition` VARCHAR(30),
    `Date of Admission` DATE,
    `Doctor` VARCHAR(50),
    `Hospital` VARCHAR(100),
    `Insurance Provider` VARCHAR(30),
    `Billing Amount` DOUBLE,
    `Room Number` INT,
    `Admission Type` VARCHAR(20),
    `Discharge Date` DATE,
    `Medication` VARCHAR(30),
    `Test Results` VARCHAR(20)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/healthcare_dataset.csv'
INTO TABLE healthcare_db.healthcare_dataset
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM healthcare_dataset;

SELECT * FROM healthcare_dataset LIMIT 5;

SELECT MIN(`Billing Amount`), MAX(`Billing Amount`) FROM healthcare_dataset;

SELECT DISTINCT `Insurance Provider` FROM healthcare_dataset;


SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Billing Amount` < 0 THEN 1 ELSE 0 END) AS negative_rows,
    ROUND(SUM(CASE WHEN `Billing Amount` < 0 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS pct_negative,
    ROUND(SUM(CASE WHEN `Billing Amount` < 0 THEN `Billing Amount` ELSE 0 END), 2) AS total_negative_value
FROM healthcare_dataset;

SELECT 
    `Admission Type`,
    COUNT(*) AS NegativeCount,
    ROUND(AVG(`Billing Amount`), 2) AS AvgNegativeBilling
FROM healthcare_dataset
WHERE `Billing Amount` < 0
GROUP BY `Admission Type`
ORDER BY NegativeCount DESC;
SELECT * FROM healthcare_dataset LIMIT 10;

SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Medical Condition`) AS conditions,
    COUNT(DISTINCT `Insurance Provider`) AS insurers,
    COUNT(DISTINCT Hospital) AS hospitals,
    COUNT(DISTINCT Doctor) AS doctors,
    ROUND(MIN(`Billing Amount`), 2) AS min_billing,
    ROUND(MAX(`Billing Amount`), 2) AS max_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset;

SELECT COUNT(*) AS negative_billing_count
FROM healthcare_dataset
WHERE `Billing Amount` < 0;


SELECT COUNT(*) AS clean_records
FROM healthcare_dataset
WHERE `Billing Amount` > 0;

SELECT 
    `Medical Condition`,
    COUNT(*) AS total_patients,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(MIN(`Billing Amount`), 2) AS min_billing,
    ROUND(MAX(`Billing Amount`), 2) AS max_billing
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY `Medical Condition`
ORDER BY total_revenue DESC;

SELECT 
    `Insurance Provider`,
    COUNT(*) AS total_patients,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY `Insurance Provider`
ORDER BY total_revenue DESC;

SELECT 
    `Admission Type`,
    COUNT(*) AS total_patients,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY `Admission Type`
ORDER BY total_revenue DESC;

SELECT 
    `Medical Condition`,
    `Admission Type`,
    COUNT(*) AS total_patients,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY `Medical Condition`, `Admission Type`
ORDER BY `Medical Condition`, avg_billing DESC;

SELECT 
    CASE 
        WHEN `Billing Amount` < 10000 THEN 'Low (Under 10K)'
        WHEN `Billing Amount` BETWEEN 10000 AND 30000 THEN 'Medium (10K-30K)'
        WHEN `Billing Amount` > 30000 THEN 'High (Above 30K)'
    END AS billing_segment,
    COUNT(*) AS total_patients,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY billing_segment
ORDER BY avg_billing DESC;

SELECT 
    `Medical Condition`,
    Gender,
    COUNT(*) AS total_patients,
    ROUND(AVG(Age), 1) AS avg_age
FROM healthcare_dataset
GROUP BY `Medical Condition`, Gender
ORDER BY `Medical Condition`, Gender;

SELECT 
    CASE
        WHEN Age < 18 THEN 'Under 18'
        WHEN Age BETWEEN 18 AND 35 THEN 'Young Adult (18-35)'
        WHEN Age BETWEEN 36 AND 55 THEN 'Middle Age (36-55)'
        WHEN Age BETWEEN 56 AND 70 THEN 'Senior (56-70)'
        ELSE 'Elderly (70+)'
    END AS age_group,
    COUNT(*) AS total_patients,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY age_group
ORDER BY avg_billing DESC;

SELECT 
    `Admission Type`,
    `Medical Condition`,
    COUNT(*) AS total_patients,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_of_total
FROM healthcare_dataset
GROUP BY `Admission Type`, `Medical Condition`
ORDER BY `Admission Type`, total_patients DESC;

SELECT 
    `Medical Condition`,
    `Admission Type`,
    ROUND(AVG(DATEDIFF(`Discharge Date`, `Date of Admission`)), 1) AS avg_stay_days,
    MIN(DATEDIFF(`Discharge Date`, `Date of Admission`)) AS min_days,
    MAX(DATEDIFF(`Discharge Date`, `Date of Admission`)) AS max_days
FROM healthcare_dataset
GROUP BY `Medical Condition`, `Admission Type`
ORDER BY avg_stay_days DESC;

SELECT 
    `Medical Condition`,
    `Test Results`,
    COUNT(*) AS total_patients,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY `Medical Condition`), 2) AS pct_within_condition
FROM healthcare_dataset
GROUP BY `Medical Condition`, `Test Results`
ORDER BY `Medical Condition`, total_patients DESC;

SELECT 
    `Admission Type`,
    `Test Results`,
    COUNT(*) AS total_patients,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY `Admission Type`), 2) AS pct_within_admission
FROM healthcare_dataset
GROUP BY `Admission Type`, `Test Results`
ORDER BY `Admission Type`, total_patients DESC;

SELECT 
    `Medical Condition`,
    Medication,
    COUNT(*) AS prescribed_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY `Medical Condition`), 2) AS pct_of_condition
FROM healthcare_dataset
GROUP BY `Medical Condition`, Medication
ORDER BY `Medical Condition`, prescribed_count DESC;

WITH abnormal_patients AS (
    SELECT 
        `Medical Condition`,
        `Admission Type`,
        Age,
        `Billing Amount`,
        `Test Results`
    FROM healthcare_dataset
    WHERE `Test Results` = 'Abnormal'
    AND `Billing Amount` > 0
)
SELECT 
    `Medical Condition`,
    `Admission Type`,
    COUNT(*) AS abnormal_count,
    ROUND(AVG(Age), 1) AS avg_age,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM abnormal_patients
GROUP BY `Medical Condition`, `Admission Type`
ORDER BY abnormal_count DESC;

SELECT 
    `Insurance Provider`,
    `Medical Condition`,
    COUNT(*) AS total_patients,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue,
    RANK() OVER(PARTITION BY `Insurance Provider` 
                ORDER BY SUM(`Billing Amount`) DESC) AS revenue_rank
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY `Insurance Provider`, `Medical Condition`
ORDER BY `Insurance Provider`, revenue_rank;

SELECT 
    `Medical Condition`,
    `Admission Type`,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue,
    NTILE(4) OVER(ORDER BY AVG(`Billing Amount`) DESC) AS billing_quartile
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY `Medical Condition`, `Admission Type`
ORDER BY billing_quartile, avg_billing DESC;

SELECT 
    `Medical Condition`,
    ROUND(SUM(`Billing Amount`), 2) AS total_revenue,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
    ROUND(SUM(SUM(`Billing Amount`)) OVER(ORDER BY SUM(`Billing Amount`) DESC), 2) AS running_total,
    ROUND(SUM(`Billing Amount`) * 100.0 / SUM(SUM(`Billing Amount`)) OVER(), 2) AS pct_of_grand_total
FROM healthcare_dataset
WHERE `Billing Amount` > 0
GROUP BY `Medical Condition`
ORDER BY total_revenue DESC;