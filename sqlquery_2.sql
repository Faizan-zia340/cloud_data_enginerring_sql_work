create database MISC;

use MISC;
-- FROM/JOIN >> WHERE >> GROUP BY >> HAVING >> SELECT >> DISTINCT >> ORDER BY >> LIMIT/OFFERS
create table Lefttable (
	Dated date,
	CountryID int,
	Units int
);

-- drop table Righttable;

create table Righttable (
	ID int,
	Country varchar(20)
);

-- DML Data Manuplation Language  

INSERT INTO Lefttable (Dated, CountryID,Units) VALUES
('2020-01-01',1,40),
('2020-01-02',1,25),
('2020-01-03',3,30),
('2020-01-04',2,35);

INSERT INTO Righttable (ID,Country) VALUES
(3,'Panama'),
(4,'Spain');

-- Querying 
select * from Lefttable;
select * from Lefttable;

-- INNER JOIN
select * 
from Lefttable as l
inner join Righttable as r
on l.CountryID = r.ID; 

-- LEFT JOIN
select * 
from Lefttable as l
left join Righttable as r
on l.CountryID = r.ID; 

-- INNER JOIN WITH SELECTED OUTCOME TABLE
select 
	l.CountryID,
	l.Units,
	l.Dated,
	r.Country
from Lefttable as l
inner join Righttable as r
on l.CountryID = r.ID; 

-- RIGHT JOIN WITH SELECTED OUTCOME TABLE
select 
	r.ID,
	r.Country,
	l.Units,
	l.Dated
from Lefttable as l
right join Righttable as r
on l.CountryID = r.ID; 

select * from Lefttable;
select * from Righttable;

-- FULL JOIN
select * 
from Lefttable as l
full join Righttable as r
on l.CountryID = r.ID;

-- LEFT ANTI JOIN 
SELECT 
	l.Dated,
	l.CountryID,
	l.Units,
	r.Country
FROM Lefttable as l
LEFT JOIN Righttable as r ON l.CountryID = r.ID
WHERE r.Country IS NULL;

-- RIGHT ANTI JOIN
SELECT 
	l.Dated,
	l.CountryID,
	l.Units,
	r.Country
FROM Lefttable as l
RIGHT JOIN Righttable as r ON l.CountryID = r.ID
WHERE l.CountryID IS NULL;

-- SEMI JOIN 
SELECT 
	l.Dated,
	l.CountryID,
	l.Units
FROM Lefttable as l
left JOIN Righttable as r ON l.CountryID = r.ID
where l.CountryID = r.ID;

-- CROSS JOIN
select * from Lefttable;
select * from Righttable;

SELECT 
	l.Dated,
	l.CountryID,
	l.Units,
	r.Country,
	r.ID
FROM Lefttable as l
CROSS JOIN Righttable as r
ORDER BY l.CountryID,r.ID;


-- SELF JOIN
--USING BIKE STORE DATABASE FOR SELF JOIN

use BikeStores;

select 
	E.first_name + ' ' + E.last_name as Employee_name, 
	M.first_name + ' ' + M.last_name as Manager_name
from [sales].[staffs] as E
left join [sales].[staffs] as M
on E.staff_id = M.manager_id;

-- GROUP BY 
SELECT state, COUNT(*) AS STATE_COUNT
FROM sales.customers
GROUP BY state;

-- GROUP BY 
-- ALSO USING HAVING 
SELECT state, COUNT(*) AS STATE_COUNT
FROM sales.customers
GROUP BY state
HAVING count(*) > 1000;

-- GROUPING SET 

SELECT
    b.brand_name AS brand,
    c.category_name AS category,
    p.model_year,
    round(
        SUM (
            quantity * i.list_price * (1 - discount)
        ),
        0
    ) AS sales
FROM
    sales.order_items i
INNER JOIN production.products p ON p.product_id = i.product_id
INNER JOIN production.brands b ON b.brand_id = p.brand_id
INNER JOIN production.categories c ON c.category_id = p.category_id
GROUP BY
    b.brand_name,
    c.category_name,
    p.model_year
ORDER BY
    b.brand_name,
    c.category_name,
    p.model_year;

-- 
SELECT
    b.brand_name AS brand,
    c.category_name AS category,
    p.model_year,
    round(
        SUM (
            quantity * i.list_price * (1 - discount)
        ),
        0
    ) sales INTO sales.sales_summary
FROM
    sales.order_items i
INNER JOIN production.products p ON p.product_id = i.product_id
INNER JOIN production.brands b ON b.brand_id = p.brand_id
INNER JOIN production.categories c ON c.category_id = p.category_id
GROUP BY
    b.brand_name,
    c.category_name,
    p.model_year
ORDER BY
    b.brand_name,
    c.category_name,
    p.model_year;

-- GROUPING ON BRANDS 
select brand, SUM(sales) as brand_sales 
from sales.sales_summary
group by brand;

select 
    brand, 
    category,
    SUM(sales) as brand_sales 
from sales.sales_summary
group by brand, category;

select SUM(sales) as brand_sales 
from sales.sales_summary;

select * from sales.sales_summary;

use BikeStores;

SELECT
	brand,
	category,
	SUM (sales) sales
FROM
	sales.sales_summary
GROUP BY
	GROUPING SETS (
		(brand, category),
		(brand),
		(category),
		()
	)
;