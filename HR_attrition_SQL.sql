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

select * from hr_at

--1-what is the overall attrition rate ?
select  attrition,count(*) as count,round(count(*)*100.0/(select count(*) from hr_at),2) as percentage  from hr_at group by attrition

--2-Attrition count by department ?
select department, attrition,count(attrition) from hr_at group by department,attrition order by department 

--3-Attrition by Gender ?
select gender,attrition,count(*) as count from hr_at group by gender,attrition

--4-Average monthly income by department ?
select department,round(avg(monthlyincome),2) from hr_at group by department

--5-Which job role har highest attrition ?
select jobrole,attrition,count(*) cn from hr_at group by jobrole,attrition  having attrition = 'Yes' order by cn desc,jobrole

--6-Attrition by business travel frequency ?
select businesstravel,attrition,count(*) from hr_at group by businesstravel,attrition

--7-Average age of employees who left v/s stayed
select attrition,round(avg(age),2) from hr_at group by attrition

--8-Attrition by marital status ?
select maritalstatus,attrition,count(*) from hr_at group by maritalstatus,attrition order by maritalstatus,attrition

--9-Which education field has most Attrition ?
select educationfield,attrition,count(*) cn from hr_at group by educationfield,attrition
having attrition = 'Yes'  order by cn desc 

--10-Average year at company by department ?
select department,round(avg(yearsatcompany),2) from hr_at group by department

--11-Attrition rate by job satisfaction level ?
select jobsatisfaction,attrition,count(*)  from hr_at group by jobsatisfaction,attrition order by jobsatisfaction

--12-Employees who work overtime v/s attrition ?
select overtime,attrition,count(*) from hr_at group by overtime,attrition order by overtime

--13-income comparison - stayed v/s left ?
select attrition, round(avg(monthlyincome),2) as averageincome from hr_at group by attrition

--14-Arrtition by work life balance rating ?
select worklifebalance,attrition,count(*) from hr_at group by worklifebalance,attrition order by worklifebalance

--15-top 5 job roles by average monthly income ?
select jobrole,round(avg(monthlyincome),2) as income from hr_at group by jobrole order by income desc limit 5