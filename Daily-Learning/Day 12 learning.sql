--SUB QUERY 

--1 WHERE STATEMENT
 ---GET THE COURSE NAME WITH HIGHEST FEE 


SELECT * FROM COURSES;
 
SELECT MAX(fee) FROM COURSES;
 
SELECT name FROM COURSES
WHERE FEE =18000;

--USE SUB QUERY

SELECT name FROM COURSES
WHERE FEE = (SELECT MAX(FEE)FROM COURSES);


 --2 SELECT STATEMENT 
  ---GET EACH COURSES NAME WITH THEIR TOTAL COLLECTED FEE

SELECT * FROM PAYMENT;

SELECT * FROM COURSES;

                                                   ---IT SHOWING JUST ONE COURSE
SELECT SUM(PAID) FROM PAYMENT
WHERE COURSE = '22C01';


--SO


SELECT C.name,(
SELECT SUM(paid) FROM PAYMENT P
WHERE P.COURSE = C.ID                             --EACH COURSE NAME WITH TOTAL PAID
)
FROM courses C;



--FROM STATEMENT


SELECT * FROM PAYMENT;

SELECT * FROM COURSES;


SELECT COURSE,SUM(PAID) FROM PAYMENT
GROUP BY COURSE;




SELECT name,P.TOTAL
FROM COURSES AS C,(
SELECT COURSE,SUM(PAID) AS TOTAL FROM PAYMENT
GROUP BY COURSE) AS P
WHERE C.ID = P.COURSE;



---ADVANCED SL TECHNIUES - NESTED QUERIES
     --STEP BY STEP SOLVED COMPLEX PROBLEM 

--LAYHALF LIST
--TOP3 SALARY EMPLOYEE FROM THE DEPARTMENT THE SALARY EXPENSES


SELECT * FROM employees;

                                                                      --dept based max salary expense
																	  ---dept based overall salary
SELECT department FROM employees;                                     ----filter null value
                                                                      -----dept based top 3 employee name with salary


SELECT * FROM employees

SELECT first_name || ' ' || last_name AS employee_name, salary 
FROM employees
where salary IS NOT NULL AND department = (
 SELECT d.department FROM(
   SELECT department,SUM(salary) AS total FROM employees
   GROUP BY department
   ORDER BY total DESC
   LIMIT 1
   ) d
 )
ORDER BY salary DESC 
LIMIT 3;


