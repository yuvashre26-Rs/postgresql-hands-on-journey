--1 CREATING TABLE AND COLOUMN 

CREATE TABLE movies(
   movies_id INTEGER PRIMARY KEY NOT NULL,
   name VARCHAR NOT NULL,
   actor VARCHAR,
   actress VARCHAR,
   year INTEGER,
   blockbuster BOOLEAN   
);

SELECT * from movies;


--2 INSERT DATA 

--INSERT ROWS

INSERT INTO movies
VALUES(1,'Darbar','Rajini','Nayanthara',2020,TRUE)


--INSERT NULL VALUE

INSERT INTO movies
VALUES(2,'Master','Vijay','NULL',2021,TRUE)               --Malavika Mohanan (actress) 


--INSERT INTO ROWS WITH PARTIAL VALUE 

INSERT INTO movies
(name,actor,movies_id)VALUES('Vikram','Ponniyin Selvan','3')         --2022 ,Trisha	,Blockbuster TRUE



--INSERT ADD ANOTHER ROWS 

INSERT INTO movies
VALUES(4,'Jailer','Rajini','Ramya Krishnan',2023,TRUE)

INSERT INTO movies
VALUES(5,'Amaran','Amaran	Sivakarthikeyan','Sai Pallavi',2024,TRUE),
(6,'Coolie','Rajinikanth','Shruti Haasan',2025,TRUE),
(7,'Jailer 2','Rajinikanth','Ramya Krishnan',2026,TRUE);



---3 READ OPERATION 

SELECT *FROM movies;  --TABLE VIEW

SELECT name,movies_id FROM movies;   -- VIEW COLUMNS

SELECT year  FROM movies       -- CELL VIEW
WHERE movies_id =2;




-- 4 UPDATE VALUES

SELECT * FROM movies;

UPDATE movies
SET actress ='Trisha'           --UPDATE NULL VALUE ID 3
WHERE name = 'Vikram'



UPDATE movies
SET name = 'Vikram'
WHERE name = 'Jailer'



UPDATE movies
SET actor ='Karthi'            --SAME MOVIE NAME UPDATE ACTOR NAME USING ID
WHERE movies_id =4



UPDATE movies
SET actor ='Vikram'
WHERE movies_id =3



UPDATE movies
SET year = 2021,blockbuster=FALSE
WHERE name = 'Darbar'



--5 DELETE ROWS 


SELECT * FROM movies;

DELETE FROM movies
WHERE movies_id=3



--6 DELETE COLUMN


SELECT * FROM movies;

ALTER TABLE movies
DROP COLUMN blockbuster


ALTER TABLE movies
DROP COLUMN year,
DROP COLUMN actress;




--7 TRUNCATE DROP TABLE

--TRUNCATE


TRUNCATE TABLE movies;             -- DELETE INSIDE INSIDE DATA NOT TABLE USING TRUNCATE



--DROP


DROP TABLE movies;                   ---DELETE MOVIES TABLE COMPLETE 




