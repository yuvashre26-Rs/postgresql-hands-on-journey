SELECT * from customers;

--1. Display the customer ID and city together using FORMAT()

SELECT FORMAT('%s%s',CUSTOMER_ID,CITY) FROM CUSTOMERS;

--2. Display the message CUSTOMER INFORMATION: followed by the city and customer ID

SELECT FORMAT('CUSTOMER_INFORMATION: %s%s',CUSTOMER_ID,CITY) FROM CUSTOMERS;

--3. Display the product name and category together in one formatted string

SELECT FORMAT('%s%s',PRODUCT_NAME,CATEGORY) FROM PRODUCTS;


--4. Display the customer email, replacing NULL with UNKNOWN using COALESCE()

SELECT COALESCE(EMAIL,'0') FROM CUSTOMERS;


--5. Display the order date in DD/MM/YYYY format

SELECT TO_CHAR(ORDER_DATE,'DD/MM/YYYY') FROM ORDERS;



--6. Display the order date in YYYY-MM-DD format


SELECT TO_CHAR(ORDER_DATE,'YYYY-MM-DD') FROM ORDERS;


--7. Display the unit price with two decimal places using TO_CHAR()

SELECT TO_CHAR(UNIT_PRICE,'FM99999.00') FROM ORDER_ITEMS;


--8. Display all city names in uppercase

SELECT UPPER(CITY) FROM CUSTOMERS;


--9. Display all product names in lowercase

SELECT LOWER(PRODUCT_NAME) FROM PRODUCTS;


--10. Extract the first three characters from every product name using SUBSTRING()

SELECT SUBSTRING(PRODUCT_NAME,1,3) FROM PRODUCTS;


--11. Extract characters from the third position onwards in every customer email


SELECT SUBSTRING(EMAIL,3) FROM CUSTOMERS;


--12. Find the position of the letter a in each product name using POSITION()

SELECT POSITION('a' IN PRODUCT_NAME) FROM PRODUCTS;



--13. Find the position of the letter o in customer emails using STRPOS()

SELECT POSITION('o' IN EMAIL) FROM CUSTOMERS;


--14. Display the length of each product name

SELECT LENGTH(PRODUCT_NAME) FROM PRODUCTS;


--15. Display the last three characters of each product name using LENGTH() and SUBSTRING()

SELECT PRODUCT_NAME, SUBSTRING(PRODUCT_NAME,LENGTH(PRODUCT_NAME)-2) FROM PRODUCTS;


--16. Display product names after applying TRIM()

SELECT TRIM(PRODUCT_NAME) FROM PRODUCTS;



--17. Display the results of LTRIM() and RTRIM() on product names

SELECT PRODUCT_NAME,LTRIM(PRODUCT_NAME) , RTRIM(PRODUCT_NAME) FROM PRODUCTS;


--18. Add zeros to the left of customer IDs using LPAD() to make their displayed length 10

SELECT CUSTOMER_ID,LPAD (CUSTOMER_ID::TEXT,10,'0') FROM CUSTOMERS;



--19. Add @ to the right of product IDs using RPAD() to make their displayed length 10

SELECT PRODUCT_ID, RPAD(PRODUCT_ID::TEXT,10,'@') FROM PRODUCTS;



--20. Replace Chennai with Madras in the city column using REPLACE()

SELECT CITY,REPLACE(CITY,'Chennai', 'Madras') AS updated_city FROM CUSTOMERS;



--21. Replace a particular part of the product name using OVERLAY()

SELECT PRODUCT_NAME, OVERLAY(PRODUCT_NAME PLACING 'SAMSUNG' FROM 1 FOR 2) FROM PRODUCTS;



--22. Display product names in reverse order

SELECT PRODUCT_NAME,REVERSE(PRODUCT_NAME) FROM PRODUCTS;



--23. Convert product names into proper case using INITCAP()

SELECT PRODUCT_NAME,INITCAP(PRODUCT_NAME) AS PNAME FROM PRODUCTS;


--24. Extract the first two characters of every customer email using LEFT().


SELECT EMAIL,LEFT(EMAIL,2) FROM CUSTOMERS;


--25. Extract the last three characters of every customer email using RIGHT()


SELECT EMAIL,RIGHT(EMAIL,2) FROM CUSTOMERS;


--26. Split customer emails using SPLIT_PART() and the @ separator. Display the username and domain separately

SELECT EMAIL, SPLIT_PART(EMAIL,'@', 1) AS NAME, SPLIT_PART(EMAIL,'@',2) AS DOMAIN FROM CUSTOMERS;



--27. Calculate the transaction amount for every order item using quantity multiplied by unit price

SELECT QUANTITY * UNIT_PRICE AS TOTALAMOUNT FROM ORDER_ITEMS;



--28. Calculate the difference between each unit price and ₹500 using subtraction

SELECT UNIT_PRICE, UNIT_PRICE-500 AS PRICE FROM ORDER_ITEMS;



--29. Display the transaction amount after rounding it to two decimal places using ROUND()



SELECT PRICE, ROUND(PRICE,2) AS AMOUNT FROM PRODUCTS;


--30. Perform the following operations on the quantity column:
--•	CEILING()
--•	FLOOR()
--•	POWER()
--•	SQRT()
--•	LOG()


SELECT 
    QUANTITY,
	CEILING(QUANTITY) AS C_VALUE,
	FLOOR(QUANTITY) AS F_VALUE,
	POWER(QUANTITY,2) AS P_VALUE,
	SQRT(QUANTITY) AS SQR_VALUE,
	LOG(QUANTITY) AS LOG_VALUE
FROM ORDER_ITEMS;



--31. Convert unit price into an integer using CAST()


SELECT UNIT_PRICE,CAST(UNIT_PRICE AS INTEGER ) FROM ORDER_ITEMS;



--32. Convert unit price into a decimal value using CAST()


SELECT UNIT_PRICE,CAST(UNIT_PRICE AS DECIMAL(10,3)) FROM ORDER_ITEMS;



--33. Calculate the remainder when quantity is divided by 2 using %.

SELECT QUANTITY,QUANTITY%2 FROM ORDER_ITEMS;


--34. Calculate the square of the quantity using POWER()


SELECT POWER(QUANTITY,2) AS SQUARE FROM ORDER_ITEMS;



--35. Calculate the square root of the quantity using SQRT()

SELECT SQRT(QUANTITY) AS SQRT_VALUE FROM ORDER_ITEMS;



--36. Convert the order date into text using TO_CHAR() and display it alongside the order ID


SELECT ORDER_ID,TO_CHAR(ORDER_DATE,'YYYY/MM/DD') AS DATE FROM ORDERS;


--37. Display the first five characters of every product name in uppercase

SELECT
    PRODUCT_NAME,
    UPPER(LEFT(PRODUCT_NAME, 5)) AS FIRST_FIVE
FROM PRODUCTS;



--38. Find the position of the letter a in a product name and extract the text starting from that position


SELECT 
     PRODUCT_NAME,
     POSITION('a' IN PRODUCT_NAME) AS POSNAME,
	 SUBSTRING(
	    PRODUCT_NAME 
		FROM POSITION('a' IN PRODUCT_NAME)
	) AS EXTNAME
FROM PRODUCTS;


--39. Replace a particular word in the product name and display its reversed version


SELECT 
    PRODUCT_NAME,
	REPLACE(PRODUCT_NAME,'Laptop','T-Shirt') AS UPDATENAME,
	REVERSE(REPLACE(PRODUCT_NAME,'Laptop','T-Shirt')) AS REVNAME
FROM PRODUCTS;



--40. Convert unit price to a numeric value, multiply it by quantity and round the result to two decimal places.


SELECT 
   UNIT_PRICE,
   QUANTITY,
   ROUND(
     CAST(UNIT_PRICE AS NUMERIC) * QUANTITY,2
   ) AS UPDATEVALU
FROM ORDER_ITEMS;



--41. Display a formatted customer message using FORMAT() and COALESCE() for a missing email.


SELECT 
    CUSTOMER_ID,
	FORMAT(
      'CUSTOMER_ID: %s | EMAIL: %s',CUSTOMER_ID,
	  COALESCE(EMAIL,'UNKNOWM')
	) AS CUSTOMER_MSG 
FROM CUSTOMERS;


--42. Display product IDs with left padding and right padding in separate columns

SELECT PRODUCT_ID, LPAD(PRODUCT_ID::TEXT,'2','0') AS LSIDE,RPAD(PRODUCT_ID::TEXT,'2','0') AS RSIDE FROM PRODUCTS;



--43. Convert city names into proper case and display their string lengths

SELECT 
    CITY,
	INITCAP(CITY) AS CITYNAME,
	LENGTH(CITY) AS LENCITY
FROM CUSTOMERS;



--44. Extract different parts of customer emails using LEFT(), RIGHT() and SUBSTRING()


SELECT 
   EMAIL,
   LEFT(EMAIL,4) AS FIRTS,
   RIGHT(EMAIL,3) AS LAST,
   SUBSTRING(EMAIL FROM 1 FOR 5) AS BOTH
FROM CUSTOMERS;


--45. Calculate the sine and cosine of 90 degrees using RADIANS(), SIN() and COS(). Round both
--results to three decimal places using ROUND() and CAST()


SELECT 
  90 AS ANGLE,
  ROUND(CAST(SIN(RADIANS(90)) AS NUMERIC),3) AS VALU_S,
  ROUND(CAST(COS(RADIANS(90)) AS NUMERIC),3) AS VALU_C;
 


















