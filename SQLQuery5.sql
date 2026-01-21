--CTE Common Table Expression
--Clean % Readable code 
--Re-usability


--WITH expressionm_name[(colun_name[,....])]
--AS
-- (CTE_defination)
--SQL statement;


WITH tables_data
AS
(
select * from sales.customers
)
select * from tables_data;


select 
sf.first_name + '' + sf.last_name as staff_name,
SUM((ot.quantity*ot.list_price)*(1-ot.discount)) as sales
from sales.staffs sf
inner join sales.orders o on o.staff_id = sf.staff_id
inner join sales.order_items ot on ot.order_id =o.order_id
group by sf.first_name + '' + sf.last_name;

select * from sales.order_items;


WITH sales_cte as(
select 
sf.first_name + '' + sf.last_name as staff_name,
year(o.order_date) as order_year,
SUM((ot.quantity*ot.list_price)*(1-ot.discount)) as sales
from sales.staffs sf
inner join sales.orders o on o.staff_id = sf.staff_id
inner join sales.order_items ot on ot.order_id =o.order_id
group by sf.first_name + '' + sf.last_name,
year(o.order_date)
)
select * from sales_cte
where order_year=2018;


WITH sales_cte as(
select 
sf.first_name + '' + sf.last_name as staff_name,
year(o.order_date) as order_year,
SUM((ot.quantity*ot.list_price)*(1-ot.discount)) as sales
from sales.staffs sf
inner join sales.orders o on o.staff_id = sf.staff_id
inner join sales.order_items ot on ot.order_id =o.order_id
group by sf.first_name + '' + sf.last_name,
year(o.order_date)
)
select * from sales_cte
order by order_year;


--CTE Common Table Expression
--Clean % Readable code 
--Re-usability


--WITH expressionm_name[(colun_name[,....])]
--AS
-- (CTE_defination)
--SQL statement;


WITH tables_data
AS
(
select * from sales.customers
)
select * from tables_data;


select 
sf.first_name + '' + sf.last_name as staff_name,
SUM((ot.quantity*ot.list_price)*(1-ot.discount)) as sales
from sales.staffs sf
inner join sales.orders o on o.staff_id = sf.staff_id
inner join sales.order_items ot on ot.order_id =o.order_id
group by sf.first_name + '' + sf.last_name;

select * from sales.order_items;


--CTE Common Table Expression
--Clean % Readable code 
--Re-usability


--WITH expressionm_name[(colun_name[,....])]
--AS
-- (CTE_defination)
--SQL statement;


WITH tables_data
AS
(
select * from sales.customers
)
select * from tables_data;


select 
sf.first_name + '' + sf.last_name as staff_name,
SUM((ot.quantity*ot.list_price)*(1-ot.discount)) as sales
from sales.staffs sf
inner join sales.orders o on o.staff_id = sf.staff_id
inner join sales.order_items ot on ot.order_id =o.order_id
group by sf.first_name + '' + sf.last_name;

select * from sales.order_items;


WITH sales_cte AS (
    SELECT 
        sf.first_name + ' ' + sf.last_name AS staff_name,
        YEAR(o.order_date) AS order_year,
        SUM((ot.quantity * ot.list_price) * (1 - ot.discount)) AS sales
    FROM sales.staffs sf
    INNER JOIN sales.orders o 
        ON o.staff_id = sf.staff_id
    INNER JOIN sales.order_items ot 
        ON ot.order_id = o.order_id
    GROUP BY 
        sf.first_name + ' ' + sf.last_name,
        YEAR(o.order_date)
)
SELECT 
    staff_name,
    order_year,
    sales,
    AVG(sales) OVER(PARTITION BY staff_name) AS avg_sales_for_staff
FROM sales_cte
ORDER BY staff_name, order_year;



SELECT 
    t.staff_name,
    t.order_year,
    t.sales
FROM (
    SELECT 
        sf.first_name + ' ' + sf.last_name AS staff_name,
        YEAR(o.order_date) AS order_year,
        SUM((ot.quantity * ot.list_price) * (1 - ot.discount)) AS sales
    FROM sales.staffs sf
    INNER JOIN sales.orders o 
        ON o.staff_id = sf.staff_id
    INNER JOIN sales.order_items ot 
        ON ot.order_id = o.order_id
    GROUP BY 
        sf.first_name + ' ' + sf.last_name,
        YEAR(o.order_date)
) AS t
ORDER BY t.staff_name, t.order_year;






WITH category_cte AS (
    SELECT 
        c.category_id,
        c.category_name,
        COUNT(p.product_id) AS product_count
    FROM production.categories c
    INNER JOIN production.products p 
        ON p.category_id = c.category_id
    GROUP BY 
        c.category_id,
        c.category_name
),
sales_cte AS (
    SELECT 
        p.category_id,
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_sales
    FROM sales.order_items oi
    INNER JOIN production.products p 
        ON p.product_id = oi.product_id
    GROUP BY 
        p.category_id
)
SELECT 
    cc.category_id,
    cc.category_name,
    cc.product_count,
    ISNULL(sc.total_sales, 0) AS total_sales
FROM category_cte cc
LEFT JOIN sales_cte sc
    ON cc.category_id = sc.category_id
ORDER BY cc.category_id;






SELECT * FROM   
(
    SELECT 
        category_name, 
        product_id
    FROM 
        production.products p
        INNER JOIN production.categories c 
            ON c.category_id = p.category_id
) t 
PIVOT(
    COUNT(product_id) 
    FOR category_name IN (
        [Children Bicycles], 
        [Comfort Bicycles], 
        [Cruisers Bicycles], 
        [Cyclocross Bicycles], 
        [Electric Bikes], 
        [Mountain Bikes], 
        [Road Bikes])
) AS pivot_table;



SELECT 
    model_year,
    [Children Bicycles], 
    [Comfort Bicycles], 
    [Cruisers Bicycles], 
    [Cyclocross Bicycles], 
    [Electric Bikes], 
    [Mountain Bikes], 
    [Road Bikes]
FROM   
(
    SELECT 
       
        c.category_name,--pivot column
        p.product_id, --grouping column
         p.model_year --aggregate column
    FROM production.products p
    INNER JOIN production.categories c 
        ON c.category_id = p.category_id
) t 
PIVOT(
    COUNT(product_id) 
    FOR category_name IN (
        [Children Bicycles], 
        [Comfort Bicycles], 
        [Cruisers Bicycles], 
        [Cyclocross Bicycles], 
        [Electric Bikes], 
        [Mountain Bikes], 
        [Road Bikes]
    )
) AS pivot_table
ORDER BY model_year;
