create table students(
name varchar(50),email varchar(225),city varchar(50),salary int,phone_number int
)
insert into students values('a','a@gmail','gwalior',2100,47364876),
('b','b@gmail','delhi',2000,47325576),
('c','c@gmail','morena',12100,4789876),
('d','d@gmail','gwalior',6100,47370876)
select *from students;
update students set salary=3500 where name='a' 
select name,email from students;
select *from students where city in('delhi');
select *from students where name,email like '%a';
select *from students where city='gwalior'and name='a';
select *from students where city='gwalior'or name='a';
select *from students where city='gwalior'and name!='a';
select sum(salary) from students;
select min(salary) from students;
select max(salary) from students;
select avg(salary) from students;

select 
name,
sum(salary)as average_salary
from students
group by name
select *from students limit 3;















