select name,marks from students;
select *from students where marks>80;
select *from students where marks>=60
select *from students where marks<40;
select *from students where city IN ('delhi','mumbai');
select *from students where name like '%a';
select *from students where city!='delhi';
select *from students where city='mumbai' AND marks>75;
select *from students where marks between 60 and 80;
select *from students order by  marks DESC;
select *from students order by name ASC LIMIT 3;

select *from students order by marks desc offset 3 limit 2;


create table sales(
sale_id serial primary key,
product_name varchar(50),
quantity int,
price decimal(10,2),
sale_date date
);

insert into sales(product_name,quantity,price,sale_date) values
('laptop',2,500.00,'2025-08-01'),
('mobile ',5,200.00,'2025-08-02'),
('tablet',3,150.00,'2025-08-03'),
('laptop',1,520.00,'2025-08-04'),
('mobile',4,180.00,'2025-08-05'),
('tablet',6,140.00,'2025-08-06')