-- عرض وتنضيف الداتا --
select * from hr_attrition   
select COUNT(*) from hr_attrition;
select COUNT (DISTINCT EmployeeNumber) from hr_attrition
select Count(*) - COUNT (DISTINCT EmployeeNumber) as duplicates from hr_attrition

select * from hr_attrition where Age IS NULL
select * from hr_attrition where Department IS NULL
select * from hr_attrition where Attrition IS NULL
select * from hr_attrition where JobRole IS NULL
select * from hr_attrition where MonthlyIncome IS NULL

Update hr_attrition set BusinessTravel = TRIM(BusinessTravel)
Update hr_attrition set  EducationField = TRIM(EducationField)
Update hr_attrition set  Gender = TRIM(Gender)
Update hr_attrition set  JobRole = TRIM(JobRole)
Update hr_attrition set MaritalStatus = TRIM(MaritalStatus)
Update hr_attrition set  Over18 = TRIM(Over18)

select DISTINCT Attrition from hr_attrition
select DISTINCT Department from hr_attrition
select DISTINCT JobRole from hr_attrition
select DISTINCT BusinessTravel from hr_attrition
select DISTINCT OverTime from hr_attrition


select COUNT(*) from hr_attrition where Age < 18;
select COUNT(*) from hr_attrition where MonthlyIncome <= 0
select COUNT(*) from hr_attrition where YearsAtCompany > TotalWorkingYears
select COUNT(*) from hr_attrition where YearsInCurrentRole > YearsAtCompany
select COUNT(*) from hr_attrition where YearsWithCurrManager > YearsAtCompany

-- عمل جداول منفصله

select EmployeeNumber,Age,Gender,MaritalStatus,Education,EducationField,Department, JobRole, JobLevel,
BusinessTravel,DistanceFromHome,OverTime,Attrition INTO employees from hr_attrition
select * from employees
select COUNT(*) from employees

select EmployeeNumber, MonthlyIncome, DailyRate, HourlyRate, MonthlyRate,PercentSalaryHike,StockOptionLevel INTO salaries
from hr_attrition
select * from salaries
select COUNT(*) from salaries

select EmployeeNumber, TotalWorkingYears, NumCompaniesWorked, YearsAtCompany, YearsInCurrentRole, YearsSinceLastPromotion, YearsWithCurrManager,
TrainingTimesLastYear INTO experince from hr_attrition
select COUNT(*) from experince

select EmployeeNumber, PerformanceRating, JobInvolvement, JobSatisfaction, EnvironmentSatisfaction,RelationshipSatisfaction, WorkLifeBalance
INTO performance_satisfaction
fROM hr_attrition;
select COUNT(*) from performance_satisfaction

select TOP 5 Attrition,CASE WHEN Attrition = 1 THEN 'Yes' ELSE 'No' END AS AttritionLabel
from hr_attrition;

select SUM(CAST(Attrition AS INT)) from employees;


 -- ربط الجداول

 select employees.EmployeeNumber,employees.Age,employees.Gender,employees.JobRole,employees.OverTime,
 employees.Department,employees.Attrition,CAST(employees.Attrition AS INT) AS Attrition_num,salaries.MonthlyIncome,
 experince.YearsAtCompany , performance_satisfaction.JobSatisfaction
 INTO HR_Final
 from employees 
 join salaries on employees.EmployeeNumber =salaries.EmployeeNumber
 join experince on employees.EmployeeNumber=experince.EmployeeNumber
 join performance_satisfaction on employees.EmployeeNumber=performance_satisfaction.EmployeeNumber

 select COUNT(*) from HR_Final
 select* from HR_Final
 SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'HR_Final';

 DROP TABLE HR_Final

 Create VIEW HR_Attrition_Final As 
select employees.EmployeeNumber, employees.Age, employees.Gender, employees.MaritalStatus,
employees.Education, employees.EducationField, employees.Department, employees.JobRole,
employees.JobLevel, employees.BusinessTravel, employees.DistanceFromHome, employees.OverTime,
employees.Attrition, CAST(employees.Attrition AS INT) AS Attrition_num,
salaries.MonthlyIncome, salaries.PercentSalaryHike, salaries.StockOptionLevel,
experince.TotalWorkingYears, experince.NumCompaniesWorked, experince.YearsAtCompany,
experince.YearsInCurrentRole, experince.YearsSinceLastPromotion, experince.YearsWithCurrManager,
experince.TrainingTimesLastYear,
performance_satisfaction.PerformanceRating, performance_satisfaction.JobInvolvement,
performance_satisfaction.JobSatisfaction, performance_satisfaction.EnvironmentSatisfaction,
performance_satisfaction.RelationshipSatisfaction, performance_satisfaction.WorkLifeBalance 

from employees
join salaries on employees.EmployeeNumber =salaries.EmployeeNumber
 join experince on employees.EmployeeNumber=experince.EmployeeNumber
 join performance_satisfaction on employees.EmployeeNumber=performance_satisfaction.EmployeeNumber



