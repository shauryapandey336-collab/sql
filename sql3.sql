create table ordersa(
order_id serial primary key,
customer_id int,
product_id int,
quantity int,
price numeric(10,2),
order_date date
);
select *from ordersa;
insert into ordersa(customer_id,product_id,quantity,price,order_date)values
(1,101,2,500,'2025-08-01'),
(1,102,1,1200,'2025-08-01'),
(2,101,3,500,'2025-08-02'),
(2,103,3,700,'2025-08-02'),
(3,104,3,1500,'2025-08-03'),
(3,104,3,500,'2025-08-03');

-- find total sales among customers 
select 
customer_id,
sum(quantity*price)as total_spent
from ordersa
group by customer_id;

-- find total quantity sold per product 
select 
product_id,
sum(quantity)as total_quantity_sold
from ordersa
group by product_id;

-- find daily sales summery 
select order_date,
sum(quantity*price)as total_sales
from ordersa
group by order_date
order by order_date;

-- find highest sales summary per day (with group by + max)
select 
order_date,
customer_id,
sum(quantity*price)as daily_spent
from ordersa
group by order_date,customer_id
order by order_date,daily_spent desc;

-- find number of order per cutomer 
select 
customer_id,
count(order_id)as total_order
from ordersa
group by customer_id;

-- join
create table customers(
customer_id int primary key,
customer_name varchar(100),
city varchar(100)
);
select *from customers;
insert into customers(customer_id,customer_name,city)values
(1,'rahul','delhi'),
(2,'sneha','mumbai'),
(3,'amit','banglore');




