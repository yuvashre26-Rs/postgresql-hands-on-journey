--DAY 5--

--16. SPLIT PART Syntax : SPLIT_PART

Select ID, SPLIT_PART(ID,'S',1) FROM STUDENTS;

Select ID, SPLIT_PART(ID,'S',2) FROM STUDENTS;   --Split pattern based prefix and suffix



--NUMERICAL OPERATION(+,-,*,/,%)

--1. ADDITION

SELECT 22+24 AS total;

--2. SUBRACTION

SELECT 1024-1022 AS Final;

--3. MUITIPLICATION

SELECT 22*24*26 As VAlue;


--4. Division

SELECT 12/3 AS divise,12.3/3 AS decimal,12.3%3 AS value;

SELECT 10/3 AS divise,10%3 AS final;




--ROUNDING :syntax ; ROUND()  --round a whole no into decimal numeric value

SELECT 14/3,ROUND(14/3,3) As total;

SELECT 14.2/3,ROUND(14.2/3,3) As total;



--CEILING AND FLOOR (neighborhood value) 

---like the decimal no take whole number its posible to take as less and top value

SELECT(5.6),CEILING(5.6) AS topvalue,FLOOR(5.6) AS lessvalue;



--POWER & EXPONENT--- SYNTAX ; POW

SELECT POW(5,2) AS SQUARE;

SELECT POW(5,3) AS CUBE;



--SQUARE ROOT 

SELECT SQRT(225) AS SQ_ROOT;



--LOG_VALUE

SELECT 25,log(25) AS Value;


--TRIGNOMETRIC OPERATION

--Find COS AND SIN VALUE 

SELECT 90, RADIANS(90),SIN(RADIANS(90));

SELECT 90, RADIANS(90),COS(RADIANS(90));


--CASTING --Change one data type into other type

SELECT '25',CAST('25'AS INTEGER), CAST ('25.5' AS DECIMAL);

  ---CAST HA TRIGNOMETRIC OPERTAION LA USE PANNA PORUM               ------EXACT VALUE venum na ith apannaum


SELECT 90,RADIANS(90),ROUND(CAST(COS(RADIANS(90)) AS NUMERIC),3);





---KNOW THE DIFFERENCE -- (NUMERICAL OPERATION)


SELECT '5' + 5;

SELECT '5' +'5'; --its not run becasuse 2 str 

SELECT '6' + 5.5;

SELECT '5.5' + 6; ----str la decimal not work

SELECT 5.5 + 6;
























