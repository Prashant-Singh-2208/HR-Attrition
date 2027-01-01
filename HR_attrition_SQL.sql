create table hr_at
(
Age int,
Attrition text,
BusinessTravel text,
DailyRate int,
Department text,
DistanceFromHome int,
Education int,
EducationField text,
EmployeeCount int,
EmployeeNumber int,
EnvironmentSatisfaction int,
Gender text,
HourlyRate int,
JobInvolvement int,
JobLevel int,
JobRole text,
JobSatisfaction int,
MaritalStatus text,
MonthlyIncome int,
MonthlyRate int,
NumCompaniesWorked int,
Over18 text,
OverTime text,
PercentSalaryHike int,
PerformanceRating int,
RelationshipSatisfaction int,
StandardHours int,
StockOptionLevel int,
TotalWorkingYears int,
TrainingTimesLastYear int, 
WorkLifeBalance int,
YearsAtCompany int,
YearsInCurrentRole int,
YearsSinceLastPromotion int,
YearsWithCurrManager int
)
drop table hr_at

-- 1. Overall attrition breakdown & percentage
SELECT attrition,
       COUNT(*) AS cnt,
       ROUND(COUNT(*) * 100.0 / NULLIF(SUM(COUNT(*)) OVER (), 0), 2) AS percentage
FROM hr_at
WHERE attrition IS NOT NULL
GROUP BY attrition
ORDER BY attrition;

-- 2. Attrition count by department
SELECT department,
       attrition,
       COUNT(*) AS cnt
FROM hr_at
GROUP BY department, attrition
ORDER BY department, attrition;

-- 3. Attrition by gender
SELECT gender,
       attrition,
       COUNT(*) AS cnt
FROM hr_at
GROUP BY gender, attrition
ORDER BY gender, attrition;

-- 4. Average monthly income by department
SELECT department,
       ROUND(AVG(monthlyincome)::numeric, 2) AS avg_income
FROM hr_at
GROUP BY department
ORDER BY avg_income DESC;

-- 5. Job roles by attrition count and rate
SELECT jobrole,
       COUNT(*) FILTER (WHERE attrition = 'Yes') AS attrition_count,
       ROUND(
           COUNT(*) FILTER (WHERE attrition = 'Yes') * 100.0 / NULLIF(COUNT(*), 0),
           2
       ) AS attrition_rate_pct
FROM hr_at
GROUP BY jobrole
ORDER BY attrition_count DESC, jobrole;

-- 6. Attrition by business travel frequency
SELECT businesstravel,
       attrition,
       COUNT(*) AS cnt
FROM hr_at
GROUP BY businesstravel, attrition
ORDER BY businesstravel, attrition;

-- 7. Average age by attrition
SELECT attrition,
       ROUND(AVG(age)::numeric, 2) AS avg_age
FROM hr_at
GROUP BY attrition;

-- 8. Attrition by marital status
SELECT maritalstatus,
       attrition,
       COUNT(*) AS cnt
FROM hr_at
GROUP BY maritalstatus, attrition
ORDER BY maritalstatus, attrition;

-- 9. Education fields by attrition count and rate
SELECT educationfield,
       COUNT(*) FILTER (WHERE attrition = 'Yes') AS attrition_count,
       ROUND(
           COUNT(*) FILTER (WHERE attrition = 'Yes') * 100.0 / NULLIF(COUNT(*), 0),
           2
       ) AS attrition_rate_pct
FROM hr_at
GROUP BY educationfield
ORDER BY attrition_count DESC, educationfield;

-- 10. Average years at company by department
SELECT department,
       ROUND(AVG(yearsatcompany)::numeric, 2) AS avg_years
FROM hr_at
GROUP BY department
ORDER BY avg_years DESC;

-- 11. Attrition count and rate by job satisfaction level
SELECT jobsatisfaction,
       attrition,
       COUNT(*) AS cnt,
       ROUND(
           COUNT(*) * 100.0 / NULLIF(SUM(COUNT(*)) OVER (PARTITION BY jobsatisfaction), 0),
           2
       ) AS pct_within_level
FROM hr_at
GROUP BY jobsatisfaction, attrition
ORDER BY jobsatisfaction, attrition;

-- 12. Overtime vs attrition
SELECT overtime,
       attrition,
       COUNT(*) AS cnt
FROM hr_at
GROUP BY overtime, attrition
ORDER BY overtime, attrition;

-- 13. Monthly income comparison by attrition
SELECT attrition,
       ROUND(AVG(monthlyincome)::numeric, 2) AS average_income
FROM hr_at
GROUP BY attrition;

-- 14. Attrition count and rate by work-life balance rating
SELECT worklifebalance,
       attrition,
       COUNT(*) AS cnt,
       ROUND(
           COUNT(*) * 100.0 / NULLIF(SUM(COUNT(*)) OVER (PARTITION BY worklifebalance), 0),
           2
       ) AS pct_within_level
FROM hr_at
GROUP BY worklifebalance, attrition
ORDER BY worklifebalance, attrition;

-- 15. Top 5 job roles by average monthly income
SELECT jobrole,
       ROUND(AVG(monthlyincome)::numeric, 2) AS income
FROM hr_at
GROUP BY jobrole
ORDER BY income DESC
LIMIT 5;
