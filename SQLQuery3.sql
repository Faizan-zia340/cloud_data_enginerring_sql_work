--group by





select 
	E.first_name + ' ' + E.last_name as Employee_name, 
	M.first_name + ' ' + M.last_name as Manager_name
from [sales].[staffs] as E
left join [sales].[staffs] as M
on E.staff_id = M.manager_id;


SELECT state, COUNT(*) AS STATE_COUNT
FROM sales.customers
GROUP BY state;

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
SELECT state, COUNT(*) AS STATE_COUNT
FROM sales.customers
GROUP BY state
HAVING count(*) > 1000;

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


SELECT
state,
COUNT(state) AS customer_per_state
FROM [sales].[customers]
GROUP BY  STATE
HAVING count(state)>200;

--grouping set
SELECT 
brand,
category,
SUM(sales) AS total_sales
FROM [sales].[sales_summary]
GROUP BY brand,category;
select SUM(sales) as brand_sales 
from sales.sales_summary;

select * from sales.sales_summary;


--roll up 
--(BRAnD)
--(BRAND,CATEGORY)
--(BRAND,CATEGORY,MODEL_YEAR)
SELECT 
brand,
category,
SUM(sales) AS total_sales
from [sales].[sales_summary]
group by 
rollup (brand,category);

SELECT 
brand,
category,
model_year,
SUM(sales) AS total_sales
from [sales].[sales_summary]
group by
rollup (brand,category,model_year);


--SUB-QUERY
SELECT customer_id FROM [sales].[customers] WHERE state= 'NY';

SELECT * FROM [sales].[orders] WHERE customer_id IN (
SELECT
customer_id FROM
[sales].[customers] 
WHERE 
state= 'NY'
)
select * from [production].[products];

select * from [production].[stocks]
    where product_id in (
    select product_id from [production].[products] where list_price > 1000
 );

select * from [production].[products];

select * from [production].[stocks]
    where product_id in (
    select product_id from [production].[products] where list_price > 1000
 );

SELECT
    order_id,
    order_date,
    (
        SELECT
            MAX (list_price)
        FROM
            sales.order_items i
        WHERE
            i.order_id = o.order_id
    ) AS max_list_price
FROM
    sales.orders o
order by order_date desc;

     SELECT
            MAX (list_price)
        FROM
            sales.order_items i



  -- Correlated Subquery
            SELECT
    product_name,
    list_price,
    category_id
FROM
    production.products p1
WHERE
    list_price IN (
        SELECT
            MAX (p2.list_price)
        FROM
            production.products p2
        WHERE
            p2.category_id = p1.category_id
        GROUP BY
            p2.category_id
    )
ORDER BY
    category_id,
    product_name;