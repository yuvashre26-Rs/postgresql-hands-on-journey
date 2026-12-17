-- DAY 2
--Filter apply using CONDITION
-- Equal operator 

select * from students WHERE city ='Cuddalore';

-- NOT equal operator(!=, <>, NOT)

select * from students WHERE city !='Cuddalore';

select * from students WHERE city <>'Cuddalore';

select * from students WHERE NOT city ='Cuddalore';

-- greater then or less then (>, <, >=, <=, !=, NOT, <>)

select * from students WHERE age > 18;

select * from students WHERE age < 18;

select * from students WHERE age >= 18;

select * from students WHERE age <= 18;

select * from students WHERE age != 18;

select * from students WHERE NOT age = 18;

select * from students WHERE age <> 18;


-- continious range values (BETWEEN, AND, IN)

select * from students WHERE age BETWEEN 18 and 24;

select * from students WHERE age IN(22,24,26);


-- TO filter NULL values(ISNULL, is NULL)

select * from students WHERE age ISNULL;

select * from students WHERE age is NULL ;

select * from students WHERE area ISNULL;

select name from students WHERE age ISNULL;


--Logical and (must satisfy a condition)


select * from students WHERE city='Cuddalore' AND age=18 AND area ='Vanniyar Palayam';

select name from students WHERE city='Cuddalore' AND age=18 AND area ='Vanniyar Palayam';



-- LOgical or

select * from students WHERE (city='Cuddalore' or city='Neyveli') AND age<>18;








