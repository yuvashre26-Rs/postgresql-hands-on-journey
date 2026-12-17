--WILDCARD FILTER
--(1 LIKE SENSITIVE
   --percentage --ZERO or more character

select name from students WHERE name LIKE 'A%';

select name from students WHERE name LIKE '%n';

select name from students WHERE name LIKE '%A%n';

select name from students WHERE name LIKE '%an%';

select name from students WHERE name LIKE 'A%n';


   --UNDERSCORE _


select name from students WHERE name LIKE 'Y____';

select name from students WHERE name LIKE '____a';

select name from students WHERE name LIKE '___s___';


  --COMBIMATIONS OF _ AND %

Select name from students WHERE name LIKE 'Y_%';

Select name from students WHERE name LIKE '%a_n';


--2 ILIKE INSENSITIVE

Select name from students WHERE name ILIKE 'y_%';


--3 SIMILAR TO 
   --ANT CHAR IN A SET []

   Select name from students WHERE name SIMILAR TO '[AYD]%';

   --FILTER WAY PIPE ( |  | )

   Select name from students WHERE name SIMILAR TO'(Yuv|Dha)%'; --)--

-- CONCATENATE --SYNTAX ; CONCAT
   --Combine string

   Select CONCAT(name,city) from students;

   Select CONCAT(name,' ',city) from students;

   Select CONCAT(name,' ',city) AS NameCity from students;

   --CONCAT WITH SEPARATOR --SYNTAX ; CONCAT_WS

   Select CONCAT_WS('/',name,city) from students;

   Select CONCAT_WS(':',name,city,area) from students;


--4. FORMAT STRING (does not accept null values and dont give o/p)

Select FORMAT ('%s %s',Name,City) from Students; --Combine coloums value using (%s)

Select FORMAT ('%s %s %I', Name,city,COALESCE (age,0)) from students; --%I for integer and COALESCE For REPLACE NULL VALUE

Select FORMAT ('INFORMATION:%s %s', Name,City) from students; -- CReate sting like this

--5 To char 

-- change multiple data type into text format -- syntax: TO_CHAR

Select TO_CHAR(joined,'YYYY/MM/DD') from students;

Select TO_CHAR(joined,'YYYY-MM-DD') from students;

Select TO_CHAR(joined,'DD/MM/YYYY') from students;

Select TO_CHAR(age,'99') from students; -- 99 take as a double digitle age shows


--6. UPPER AND LOWER CASE
