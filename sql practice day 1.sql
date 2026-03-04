create database goldy;
use goldy;

create table user2(
id int primary key,
name varchar(50) not null,
email varchar(50) unique not null,
gender enum('male','female','other'),
salary decimal(10,2), 
date_of_birth date,
created_at timestamp default current_timestamp
);


INSERT INTO user2 (id, name, email, gender, salary, date_of_birth, created_at) VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'male', 55000.50, '1998-05-10', CURRENT_TIMESTAMP),
(2, 'Priya Verma', 'priya@gmail.com', 'female', 62000.75, '1996-08-15', CURRENT_TIMESTAMP),
(3, 'Amit Kumar', 'amit@gmail.com', 'male', 48000.00, '1997-12-01', CURRENT_TIMESTAMP),
(4, 'Sneha Reddy', 'sneha@gmail.com', 'female', 71000.25, '1995-03-22', CURRENT_TIMESTAMP),
(5, 'Alex Johnson', 'alex@gmail.com', 'other', 53000.90, '1999-07-18', CURRENT_TIMESTAMP);


INSERT INTO user2 (id, name, email, gender, salary, date_of_birth) VALUES
(6, 'Rohan Das', 'rohan@gmail.com', 'male', 45000.00, '1998-11-20'),
(7, 'Ananya Singh', 'ananya@gmail.com', 'female', 68000.50, '1997-04-12');

insert into user2 (id,name,salary,email,gender,date_of_birth) values
  (8,'Sai Priya',80000.00,'saipriya@gmail.com','female','2002-08-05');


select * from user2;

desc user2;

select name as user_name, email as user_email from user2;

alter table user2 add column isActive boolean default true;

alter table user2 modify column name varchar(100);

alter table user2 modify column salary decimal(10,2) after name;

select * from user2 where salary>50000;

select * from user2 where gender = 'male';

select * from user2 where name like 'A%';

select * from user2 where name like '%n';

select * from user2 where name like '_a%';

select * from user2 order by name desc;

select * from user2 limit 5 ;

select * from user2 order by salary desc limit 5;

select * from user2 order by salary desc limit 1 offset 1;

select * from user2 order by salary desc limit 1;


update user2
set salary= 60000.00
where id=1;

update user2
set salary= 70000
where id=5;

update user2 
set date_of_birth= '2002-08-05'
where id=4;

update user2 
set name= 'goldy sahu', email= 'goldy@gmail.com'
where name='sneha reddy';

update user2
set salary= salary+10000
where salary<50000;

update user2
set salary =
  case
    when salary<60000 then salary+10000
    when salary<70000 then salary+15000
    else salary
  end;
  
  
  
  select * from user2;
  
  -- count all the users
  
  select count(*) from user2;
  
  select count(*) from user2 where gender= 'female';
  
  select min(salary) as minimum_salary , max(salary) as maximum_salary from user2;
  
  select sum(salary) as total_salary from user2;
  
  select avg(salary) as average_salary from user2;
  
  
  select gender, avg(salary) as average_salary from user2 group by gender;
  
  -- count users by gender
  
  select gender, count(*) as total_users
  from user2
  group by gender;
  
  -- average salary by gender
  select gender, avg(salary) as average_salary
  from user2
  group by gender;
  
  -- highest salary by gender
  
  select gender , max(salary) as maximum_salary 
  from user2
  group by gender;
  
  -- lowest salary by gender
  
  select gender, min(salary) as minimum_salary
  from user2 group by gender;
  
  
SELECT DATE(created_at), COUNT(*) 
FROM user2
GROUP BY DATE(created_at);

-- gender more than 2 users 

select gender, count(*)
from user2 
group by gender
having count(*)>2;

-- gender having salary more than average salary > 50000

select gender ,avg(salary)
from user2 
group by gender
having avg(salary) > 50000;

select 
  case 
      when salary < 50000 then 'low'
      when salary between 55000 and 60000 then 'midium'
      else 'high' 
      end as salary_range , count(*)
      from user2 
      group by salary_range;
      
      select * from user2;
      
      
      select 
          case 
             when salary <= 65000 then 'low'
             when salary between 66000 and 80000 then 'midium'
             else 'high'
           End as salary_range , count(*)
           from user2 
           group by salary_range;
           
           
           
    --- get the youngest user per gender
    
    select gender , min(date_of_birth)
    from user2
    group by gender;
    
    
    -- count user by year of joining
    
    select year(created_at) , count(*)
    from user2 
    group by year(created_at);
    
    
    -- gender with highest average salary
    
    select gender , avg(salary) as avg_salary
    from user2
    group by gender
    order by avg_salary desc
    limit 1 ;
    
    -- gender with lowest salary 
    
    select gender , min(salary) as minimum_salary
    from user2
    group by gender
    order by minimum_salary  
    limit 1;
    
    -- count user by date of birth 
    
    select year(date_of_birth) , count(*)
    from user2
    group by year(date_of_birth) order by year(date_of_birth) desc;
    
    
    -- duplicate year of birth 
    
    select year(date_of_birth) , count(*)
    from user2 
    group by year(date_of_birth)
    having count(*) >1;
    
  
  
  
  
  
  




