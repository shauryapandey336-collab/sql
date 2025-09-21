create table teacher(
id serial primary key,
name varchar(50),
age int,
course varchar(50)
);
insert into teacher(name,age,course)values
('rahul sharma',20,'cs'),
('priya singh',22,'data anayalatics'),
('amit verma',20,'python'),
('neha yadav',23,'sql');

select *from teacher;
update students set age=30 where name='priya singh';
select name,course from teacher;
select *from students where age>21;
update teacher set age=age+1 where course='sql';    //multiple updatekelie
delete from teacher where name='amit verma';
delete from teacher where age<21;




