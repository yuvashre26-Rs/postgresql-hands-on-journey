--usage of numerical oerataion in realtime--


SELECT * FROM productsales;


SELECT *,QUANTITY * unitprice AS TOTAL_SALES from productsales;

SELECT *,(QUANTITY*(UNITPRICE - DISCOUNT)+SHIPPINGFEE)%8 AS TOTAL_SALES FROM PRODUCTSALES;
