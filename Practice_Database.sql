-- creating a database 
create database practice_database ;

-- creating user with specific password
create user'nav'@'localhost' identified by 'password_here';

/* Permission to users on database : SELECT,INSERT,UPDATE,DELETE,ALL
.* - all tables in this database */
grant all on practice_database to nav@localhost;

-- creating first table
create table courses (
course_id int primary key,
course_name varchar(50),
Fee decimal(10,2)
);

-- to retrieve the data​ in table, * - whole table
select * from courses ;

-- inserting data 
Insert into courses(course_id,course_name,fee) values (91,'Journalism',42000.00);

-- creating second table 
-- foreign key (column_name) references table_name (columnn_name)
create table students(
student_id int primary key ,
name varchar(50) not null ,
age int check (age > 17 ),
email varchar(100) unique,
course_id int, foreign key(course_id) references courses(course_id)
);

select * from students;

Insert into students(student_id,name,age,email,course_id) values (26,'neha',22,'neharoy234@gmail.com',24);

-- removing duplicate Values/rows
select distinct name from students ;

-- where condition
select * from students 
where age < 24 ;

-- sorting data with order by
select * from students
order by age ;

-- limit number of rows
select * from students 
order by age desc 
limit 2 ;

-- Alias ; another name for column 
select email as email_id from students ;

-- sorting by Multiple Columns:
select * from students
order by age asc , student_id desc;

-- Sorting with Expressions:
select * from students 
order by length(name) ;

-- Sorting with CASE Statements:
select * from students
order by
case
when course_id > 30 
then 'H'
else 'L'
end, course_id;

-- sorting with abs(value)
select fee from courses
Order by ABS(fee) ;

-- Sorting with Aliases
select course_id ,course_name, fee*3 as complete_fee from courses 
order by fee desc ;

-- filtering Using IN Operator 
select * from students
where name in ('tanisha' , 'tanya') ;

-- filtering using OR
select * from students 
WHERE age<22 OR name = 'Navneet' ;

-- filtering using AND
select * from students 
where Age=20 AND name = 'Navneet' ;

-- filtering using not operator 
select * from students 
where not name = 'Tanisha' ;

-- Aggregate Functions (COUNT, SUM, AVG, MAX, MIN)
select count(course_id) as total_courses from courses ;

select sum(age) as total_age from students ;

select avg(student_id) as avg_students from students ;

select max(fee) as max_fee from courses ;

select min(fee) as min_fee from courses ;

-- Grouping Data with GROUP BY 
select course_name , AVG(Fee) as  avg_fee
from courses 
group by course_name ;

-- filtering data with having
select course_name , sum(Fee) as  total_fee
from courses 
group by course_name
having total_fee < 200000 ;

-- practicing nested subqueries - finding third highest fees 

select course_id , course_name ,fee from courses 
where fee < (select max(fee) as max_fee 
from courses
where fee < (select max(fee) as max_fee from courses )) 
order by fee desc
limit 1;

-- JOIN Operations ; 

-- inner join 
select s.course_id , c.course_name , c.fee , s.name , s.student_id
from courses as c
inner join students as s on c.course_id = s.course_id ;

-- left join 
select s.student_id , c.course_name , s.name , c.fee 
from courses as c
left join students as s on c.course_id = s.student_id ;

-- right join 
select c.course_id , c.course_name ,s.name , s.email
from courses as c 
right join students as s on c.course_id = s.student_id ;

-- full join 
select c.course_id , c.course_name ,s.name , s.email ,c.fee
from courses as c 
full outer join students as s on c.course_id = s.student_id ;

-- updating data 
set sql_safe_updates = 0 ;
update students 
set email = 'navneetkaur555@gmail.com'
where name = 'Navneet' ;

select * from students 
where name = 'navneet' ;

-- alter table
alter table courses 
add location varchar(50) ;

-- stored procedures - creating function for specific command
Delimiter //
create procedure studentinfo
( in name varchar(50))
begin
select c.course_id , c.course_name , c.fee , s.name ,s.email ,s.age
from courses as c 
inner join students as s on c.course_id = s.course_id ;
end
// Delimiter ;
call studentinfo('navneet');


-- CTEs

With course_compfee as 
(select course_id , sum(fee) as total_fee 
from courses 
group by course_id  )
select s.name , s.age ,s.email , s.student_id , ccp.total_fee
from students as s
join course_compfee as ccp on ccp.course_id = s.course_id ;
















