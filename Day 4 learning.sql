--day 4 

---UPPER AND LOWER CASE

SELECT CITY FROM STUDENTS WHERE UPPER(CITY)='PANRUTI';  --But not reccomend for not using INDEXING

SELECT NAME,UPPER (NAME) FROM STUDENTS;

-- SUBSTRING

  --FOR SPLIT SPESIFIC TEXT AND STRING --for split contry code with phone number

  SELECT ID,SUBSTRING(ID,3,6) FROM STUDENTS;

  SELECT ID,SUBSTRING(ID,3) FROM STUDENTS;

-- POSITION of  STRING --Searching position of the string 1st 

SELECT ID,POSITION('S' IN ID) FROM STUDENTS; --find pos

SELECT ID, SUBSTRING(ID,POSITION('S' IN ID)) FROM STUDENTS;
                                   ---pattern matching result 

SELECT ID,STRPOS(ID,'S') FROM STUDENTS;         ---find pos


--LENGTH OF THE STRING


SELECT CITY, LENGTH(CITY) FROM STUDENTS;

SELECT CITY,SUBSTRING (CITY,LENGTH(CITY)-2) FROM STUDENTS;

--TRIM

SELECT NAME,LENGTH(NAME) FROM STUDENTS
ORDER BY NAME;

SELECT NAME,LTRIM(NAME),RTRIM(NAME),TRIM(NAME) FROM STUDENTS
ORDER BY NAME;
								   

--PADDING--
  --TO APPEND A FIXED NO OF CHARACTER

  SELECT ID,LPAD(ID,'10','0') FROM STUDENTS;   --SYNTAX : LPAD add lest side

  SELECT ID,RPAD(ID,'10','@') FROM STUDENTS;    --SYNTAX : RPAD


 --REPLACE --TO REPLACE A STRING

 SELECT CITY, REPLACE(CITY,'Pondicherry','PONDY') from students;  ----replace overall coloumn


 --OVERLAY -- replace particular

 SELECT ID,OVERLAY(ID PLACING '2024' from 1 for 2) from students;

 --REVERSE STRING

 SELECT CITY, REVERSE(CITY) FROM STUDENTS;


 ---INITCAP --CHNAGE 1st letter capital and remaining change into small

 SELECT AREA,INITCAP(AREA) FROM STUDENTS;


 --LEFT & RIGHT FUNCTION

 SELECT ID,LEFT(ID,2),RIGHT(ID,3) from students;


 

 

 

 

