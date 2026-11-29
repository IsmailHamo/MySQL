
-- Row counts
-- categories: 8
-- customers: 88
-- customer_demographics: 0
-- customer_customer_demo: 0
-- employees: 8
-- region: 4
-- shippers: 3
-- suppliers: 29
-- products: 76
-- orders: 802
-- order_details: 2091
-- territories: 53
-- employee_territories: 48
-- 1. customers → orders


-- 1. Write a query to rank each customer based on the total value of their orders, with 1 being the highest order value.

with customers_total as (select 
  o.customer_id,
        SUM(od.unit_price * od.quantity) AS total_value
        from orders o
        join order_details od on od.order_id=o.order_id
        group by o.customer_id
        )
        
        select customer_id , total_value,
        rank() over(order by total_value desc)
        from customers_total;
        
-- 2.Write a query to find the second highest unit price of products in each category.

  with price_product as (
   select 
    c.category_name,
    p.unit_price unit_price,
    rank() over (partition by  c.category_name
        order by p.unit_price desc
    ) as price_rank
from categories c
join products p on p.category_id = c.category_id
)

select category_name , unit_price
from price_product
where price_rank=2;

-- 3. Write a query to calculate the total sales amount each
-- employee made and include a running total (cumulative sum)
-- of these sales
 
 with total_sales_per_emp as(
 select e.employee_id, last_name,first_name ,sum(od.unit_price * od.quantity) total_sales
    
    from employees e
    join orders o on o.employee_id= e.employee_id
    join order_details od on od.order_id = o.order_id
    group by e.employee_id )
    
   select employee_id, last_name,first_name ,total_sales,
   sum(total_sales) over(order by total_sales) runing_sum
   from total_sales_per_emp;
   
-- 4.Write a query to find out the employees whose average order
-- value is higher than the average order value of all employees.
     
   with total_orders_employees as (
    select e.employee_id, e.first_name,e.last_name,o.order_id,
        sum(od.unit_price * od.quantity) AS total_order
    from employees e
    join orders o
        on o.employee_id = e.employee_id
    join order_details od
        on od.order_id = o.order_id
    group by  e.employee_id,e.first_name,e.last_name,o.order_id
     ),
avg_total_orders as (
    select employee_id,first_name,last_name,
        avg(total_order) AS avg_orders
    from total_orders_employees
    group by  employee_id, first_name, last_name
)

select * from avg_total_orders ;

-- 5.Write a query to find the employee who processed the most orders each year.

with emply_orders_per_years as(
    select e.employee_id, e.first_name,e.last_name,
    year(order_date) as yr ,count(order_id) num_orders
    from employees e 
    join orders o on o.employee_id=e.employee_id
    group by e.employee_id, e.first_name,e.last_name,year(order_date)),
    ranked_order as( select * ,
    rank() over(partition by employee_id order by num_orders desc ) as rnk
    from emply_orders_per_years)
    select employee_id, first_name,last_name,yr,num_orders
    from ranked_order
    where rnk=1;
    
    
  -- 6. Write a query to find the top 3 most expensive products in
-- each category. 
     with category_pric as (
     select c.category_name,p.product_id,p.product_name ,unit_price
     from categories c
     join products p on p.category_id= c.category_id
     group by c.category_name,p.product_id,p.product_name),
     rnk_exp as (
         select *,
         rank() over (partition by category_name  order by unit_price desc) as max_price
         from category_pric)
         
      select *
         from rnk_exp
		 where max_price in  (1,2,3);
         
  -- 7. Calculate total sales per category and show each category’s percentage of total sales
  with category_total_sales as (
    select c.category_name , sum(od.unit_price * od.quantity) total_sal
    from categories c
    join products p on p.category_id = c.category_id
    join order_details od on od.product_id= p.product_id
    group by c.category_name),
    total_sales as(
    select *,
    sum(total_sal) over()total
    from category_total_sales)
     
    SELECT
    category_name,
    total_sal,
    round(total_sal / total * 100, 2) AS percentage
FROM total_sales
ORDER BY percentage desc;

     
 -- 8 Find customers whose total order value is above the
-- average customer order value
 
 with customer_total as (
    select
        c.customer_id,
        c.company_name,
        sum(od.unit_price * od.quantity) as total_order_value
    from customers c
    join orders o
        on o.customer_id = c.customer_id
    join order_details od
        on od.order_id = o.order_id
    group by
        c.customer_id,
        c.company_name
),
customer_avg as (
    select *,
        avg(total_order_value) over () as avg_customer_value
    from customer_total
)
select
    customer_id,
    company_name,
    total_order_value,
    avg_customer_value
from customer_avg
where total_order_value > avg_customer_value
order by total_order_value desc;
    
    
-- 9.Find products that have never been ordered
 select p.product_id ,p.product_name
 from products p
 left join order_details od on od.product_id= p.product_id
 left join orders o on o.order_id =od.order_id
 where od.product_id is null
 group by p.product_id ,p.product_name;
 
-- 10. For each employee, calculate total sales per year
 with total_sales as (
select e.employee_id,first_name,last_name,year(o.order_date) as sales_year,
sum(od.unit_price * od.quantity) total_sal
from employees e
join orders o on o.employee_id= e.employee_id
join order_details od on od.order_id= o.order_id
group by e.employee_id,e.first_name,e.last_name,year(o.order_date)),
 
 per_year as (
 select employee_id,first_name,last_name,sales_year,
 sum(total_sal) over (partition by sales_year order by sales_year ) sum_year
 from total_sales)
 select * from per_year;

    
    
    
    
