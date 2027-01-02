
--COMMON TABLE EXPRESSION -CTE

-- How many employees are earning a salary higher than 
-- the company's average salary, categorized by gender?

SELECT * FROM employees



--1) FINDING THE COMPANY AVG SALARY 

SELECT AVG(Salary) FROM employees;



--2) FINDING THE COMPANY higher salary than  AVG SALARY

WITH avgsalary AS(
	SELECT AVG(salary) as average FROM employees
)                                                                               --TEMPRORY AVG TAVBE CREATE
SELECT e.* FROM employees e, avgsalary
WHERE salary > average;



--3) Categorizing the employees by their Gender



WITH filtered_employees as (
	WITH avgsalary AS(
		SELECT AVG(salary) as average FROM employees
	)
	SELECT e.* FROM employees e, avgsalary
	WHERE salary > average
) 
SELECT gender, COUNT(gender) FROM filtered_employees
GROUP BY gender;









