select *
from sales.orders o
inner join sales.customers c on o.customer_id = o.customer_id
where c.city = 'New York'


select 
first_name ,
last_name
from sales.customers c
where
exists(
select  count(*) 
from sales.orders o
where o.customer_id = c.customer_id
group by(customer_id)
having count(*)>=2 
);


select 
first_name ,
last_name
from sales.customers c
where
exists(
select  count(*) 
from sales.orders o
where o.customer_id = c.customer_id
group by(customer_id)
having count(*)>=2 
);


SELECT 
    first_name,
    last_name
FROM sales.customers
WHERE customer_id IN (
    SELECT customer_id
    FROM sales.orders
    GROUP BY customer_id
    HAVING COUNT(*) >= 2
);

SELECT
    product_name,
    list_price
FROM
    production.products
WHERE
    product_id = ANY (
        SELECT
            product_id
        FROM
            sales.order_items
        WHERE
            quantity >= 2
    )
ORDER BY
    product_name;
  
  SELECT
    AVG (list_price) avg_list_price
FROM
    production.products
GROUP BY
    brand_id
ORDER BY
    avg_list_price;


 Select 
 first_name,
 last_name
 from sales.staffs
 union
 select first_name,last_name 
 from  sales.customers

 Select 
 first_name,
 last_name
 from sales.staffs
 union all
 select first_name,last_name 
 from  sales.customers

 Select 
 first_name,
 last_name
 from sales.customers
 group by 
 having count(*)=2

 SELECT
    product_id
FROM
    production.products
EXCEPT
SELECT
    product_id
FROM
    sales.order_items;



 --leet code