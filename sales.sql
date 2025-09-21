select *from sales;
update sales set quantity=4 where price=500.00;
select sum(quantity*price) as total_sales from sales;
select avg(price) as avg_price from sales;
select count(*)as total_sales from sales;
select max(price)as highest_price from sales;

