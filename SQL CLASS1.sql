-- Section 1. Querying data
-- FULLY QUALIFIED NAMING
--[BikeStores].[sales].[customers]
--[DATABASE].[SALES].[TABLE/VIEW]

SELECT * FROM [BikeStores].[sales].[customers];

SELECT first_name  FROM [BikeStores].[sales].[customers];
SELECT first_name,last_name  FROM [BikeStores].[sales].[customers];


--CONDITIONS (WHERE)


SELECT * FROM [BikeStores].[sales].[customers] WHERE state='NY' ;
SELECT * FROM [BikeStores].[sales].[customers] WHERE customer_id>100 ;
SELECT * FROM [BikeStores].[sales].[customers] WHERE state!='NY' ;
SELECT * FROM [BikeStores].[sales].[customers] WHERE state<>'NY' ;

--operators (AND,OR,NOT,between)
SELECT * FROM [BikeStores].[sales].[customers] WHERE customer_id>100 AND state='NY' ;
SELECT * FROM [BikeStores].[sales].[customers] WHERE phone is not null;--recommended
SELECT * FROM [BikeStores].[sales].[customers] WHERE phone<>'null'


--SORTING (ORDER BY,ASCENDING,DESCENDING)
SELECT * FROM [BikeStores].[sales].[customers] order by first_name;
SELECT * FROM [BikeStores].[sales].[customers] order by first_name,STATE;
SELECT * FROM [BikeStores].[sales].[customers] order by STATE, first_name; 

SELECT * FROM
[BikeStores].[sales].[customers] 
order by STATE DESC , first_name ASC;

SELECT * FROM
[BikeStores].[sales].[customers] 
order by STATE DESC , first_name DESC;

--LIMITING (TOP,OFFSET,FETCH)
--offset works with order by
--OFFSET offset _row_count{ROW|ROWS} 
--FETCH {first|next} fetch_row_count{ROW|ROWS} on;y
SELECT TOP(15) *
FROM [BikeStores].[sales].[customers];

SELECT * FROM [BikeStores].[sales].[customers] order by first_name;

--offset
SELECT * FROM
[BikeStores].[sales].[customers] 
order by first_name 
offset 10 rows;

--fetch
SELECT * FROM
[BikeStores].[sales].[customers] 
order by first_name 
offset 10 rows
fetch next 10 rows only;


-- Using the SQL Server OFFSET FETCH example
SELECT
    product_name,
    list_price
FROM
    production.products
ORDER BY
    list_price,
    product_name;


SELECT
    product_name,
    list_price
FROM
    production.products
ORDER BY
    list_price,
    product_name 
OFFSET 10 ROWS;


SELECT
    product_name,
    list_price
FROM
    production.products
ORDER BY
    list_price,
    product_name 
OFFSET 10 ROWS 
FETCH NEXT 10 ROWS ONLY;

--Using the OFFSET FETCH clause to get the top N rows
SELECT
    product_name,
    list_price
FROM
    production.products
ORDER BY
    list_price DESC,
    product_name 
OFFSET 0 ROWS 
FETCH FIRST 10 ROWS ONLY;

SELECT first_name,last_name  FROM [BikeStores].[sales].[customers]
where customer_id between 101 and 155;
SELECT *  FROM [BikeStores].[sales].[customers] where first_name='Marget' or last_name='Bates' ;


--like ( with wildcard)
--% (percent sign)
--
--
SELECT * FROM
[BikeStores].[sales].[customers] 
where first_name like'Aa_on'


SELECT * FROM
[BikeStores].[sales].[customers] 
where first_name like'Aa%'


SELECT * FROM
[BikeStores].[sales].[customers] 
where first_name like '[A_C]%';
SELECT * FROM
[BikeStores].[sales].[customers] 
where first_name like '[^A_C]%';

--concatination and ALIAS
SELECT first_name,last_name, first_name +' '+ last_name  as full_name  FROM
[BikeStores].[sales].[customers] 
 ;

 SELECT first_name,last_name, first_name +' '+ last_name   as full_name ,* FROM
[BikeStores].[sales].[customers] 
 ;
