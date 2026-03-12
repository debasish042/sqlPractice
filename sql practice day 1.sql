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
    
    
    select * from user2;
    
    -- aggregate funstions 
    
    -- count()
    
    select count(*) from user2;
    
    select count(*) from user2
    where gender="female";
    
    select gender,count(*)
    from user2
    group by gender;
    
    -- min() and max()
    
    select gender, min(salary) as minimum_salary,
    max(salary) as maximum_salary
    from user2
    group by gender;
    
    -- sum()
    
    select sum(salary) as Total_salary
    from user2 ;
    
    select gender , sum(salary) as Total_salary
    from user2 
    group by gender;
    
    
    --- avg()
    
    select avg(salary) as average_salary
    from user2;
    
    
    select gender, avg(salary) as average_salary
    from user2
    group by gender;
    
    
    
    ---- String functions 
    
    --- length()
    
    select name, length(name)
    from user2;
    
    --- lower(), upper()
    
    select name, lower(name) as lowercase_name, upper(name) as uppercase_name
    from user2;
    
    -- concat
    
    select concat(name,'<',email,'>') as user_concat from user2;
    
    -- Date functions 
    
    -- now()
    
    select now();
    
    
    --- year(), month(), day()
    
    select name , year(date_of_birth) as birth_year 
    from user2;
    
    select year(date_of_birth) as birth_year, name
     from user2
     group by year(date_of_birth),name
     order by birth_year desc;
     
     -- find the birth year of all users 
     
     select name, year(date_of_birth) as birth_year
     from user2
     order by birth_year;
     
     -- find user born in specific year
     
      select * from 
      user2
      where year(date_of_birth)=1999;
      
      -- find user born in month july
      
      select * from user2 
      where month(date_of_birth) = 7;
      
      -- find user born in 18th day of any month
      
      select * from user2 
      where day(date_of_birth) = 18;
      
      -- find users older than 26
      
      select name,
      timestampdiff(year,date_of_birth,curdate()) as age
      from user2 
      where timestampdiff(year,date_of_birth,curdate())>=26
      order by age desc;
      
      -- find users whose birth month is this month
      
      select * from user2 
      where month(date_of_birth)=month(curdate());
    
    
    -- find users whose date of birth is today 
    
    select * from user2 
    where day(date_of_birth)= day(curdate());
    
    -- count users born in each year
    
    select Year(date_of_birth) as birth_year,
    count(*) as total_user
    from user2
    group by year(date_of_birth)
    order by birth_year desc;
    
    -- find the youngest user 
    
    select * from user2 
    order by date_of_birth desc
    limit 1;
    
    -- find the oldest user 
    
    select * from user2 
    order by date_of_birth
    limit 1 ;
    
    -- find the 2nd youngest user 
    
    select * from user2 
    order by date_of_birth desc
    limit 1 offset 1;
    
    -- count users born in each month 
    
    select month(date_of_birth) as birth_month
    , count(*) as total_users 
    from user2
    group by month(date_of_birth)
    order by birth_month desc;
    
    -- find users created this year 
    
    select * from user2 
    where year(created_at) = year(curdate());
    
    -- find average salary by gender 
    
    select gender , avg(salary) as average_salary 
    from user2 
    group by gender ;
    
    -- find user whose date of birth is in next 7 days 
    
    select * from user2 
    where dayofyear(date_of_birth)
    between dayofyear(curdate())
    and dayofyear(curdate()) + 7 ;
    
    
    -- find users whose date of birth is today
    
    select name, date_of_birth 
    from user2 
    where month(date_of_birth)= month(curdate())
    and day(date_of_birth) = day(curdate());
    
    
    -- find user whose date of birth in next 7 days 
    
    select name, date_of_birth 
    from user2 
    where dayofyear(date_of_birth)
    between dayofyear(curdate())
    and dayofyear(curdate())+ 34;
    
    
    -- find age of each user 
    
    select name ,
    timestampdiff(year,date_of_birth,curdate()) as age
    from user2
    order by age;
    
    
    -- find users whose age is greater than 25
    
    select * from user2
    where timestampdiff(year,date_of_birth,curdate()) >= 20;
    
    -- find youngest user 
    
    select * from user2 
    order by date_of_birth desc
    limit 1;
    
    -- find the second youngest user 
    select * from user2 
    order by date_of_birth desc 
    limit 1 offset 1;
    
    -- find the user created this month 
    
    select * from user2 
    where year(created_at)= year(curdate())
    and month(created_at)= month(curdate());
    
    -- find users  created each year
    
    select year(created_at) as creation_year,
    count(*) as total_users
    from user2 
    group by creation_year;
    
    -- conditional functions
    
    -- if()
    
    select name , gender , if(gender='female','yes','no') as is_female
    
    from user2;
    
    
    --- foreign key 
  
  
  drop table addresses;
  
  desc addresses;
  
  
  
  create table user9(
  id int primary key,
  name varchar(50) ,
  email varchar(50),
  city varchar(50)
  );
  
  desc user9;
  
  create table orders(
  id int primary key,
  user_id int,
  product varchar(50),
  amount decimal(10,2),
  order_date date,
  constraint fk_user foreign key(user_id) references user9(id)
  on delete cascade
  );
  
  desc orders;
  
  INSERT INTO user9 VALUES
(1,'Rahul','rahul@gmail.com','Delhi'),
(2,'Amit','amit@gmail.com','Mumbai'),
(3,'Priya','priya@gmail.com','Bangalore'),
(4,'Neha','neha@gmail.com','Hyderabad'),
(5,'Karan','karan@gmail.com','Chennai');

select * from user9;

INSERT INTO orders VALUES
(101,1,'Laptop',70000,'2026-01-10'),
(102,1,'Mouse',800,'2026-02-15'),
(103,2,'Phone',30000,'2026-02-20'),
(104,3,'Keyboard',1500,'2026-03-01'),
(105,3,'Monitor',12000,'2026-03-05');

select * from orders;


--- join questions 

 -- Get all the users and their orders 
 
 select u.name , o.product 
 from user9 u
 join orders o
 on u.id = o.user_id;
 
 -- show user name and order amount 
 select u.name , o.amount
 from user9 u 
 join orders o
 on u.id=o.user_id;
 
 -- show all the users even if they don't have any order
 
 select u.name, o.product 
 from user9 u 
 left join orders o 
 on u.id=o.user_id;
 
 -- find users who have placed ordes 
 
 select u.name , o.product 
 from user9 u
  join orders o
 on u.id=o.user_id;
 
 -- find users who have not placed orders 
 
 select u.name
 from user9 u
 left join orders o
 on u.id=o.user_id
 where o.id is null;
 
 
 -- count orders per user 
 
 select u.name , count(o.id) as total_orders
 from user9 u 
 left join orders o 
 on u.id= o.user_id
 group by u.name;
 
 -- find total amount spent by each user 
 
 select u.name , sum(o.amount) as total_spent
 from user9 u 
 left join orders o 
 on u.id=o.user_id
 group by u.name;
 
 -- find users who spent more than 20000
 
 select u.name , sum(o.amount) as total_spent
 from  user9 u  
 join orders o 
 on u.id = o.user_id 
 group by u.name 
 having sum(o.amount) > 20000;
 -- find highest order amount 
 select u.name, max(o.amount) as Highest_spent
 from user9 u 
 join orders o 
 on u.id = o.user_id 
 group by u.name
 limit 1;
 
 select u.name , o.amount 
 from user9 u
 join orders o 
 on u.id = o.user_id 
 order by o.amount desc 
 limit 1 ;
 
 
 -- find users who ordered laptop 
 
 select u.name 
 from user9 u 
 join orders o 
 on u.id = o.user_id
 where o.product ='laptop';
 
 -- find users with more than 1 order 
 
 select u.name , count(o.id) 
 from user9 u 
 join orders o
 on u.id = o.user_id
 group by u.name
 having count(o.id)>1;
 
 -- find the latest order of each user 
 
 select u.name , max(o.order_date) as latest_order
 from user9 u
 join orders o 
 on u.id = o.user_id
 group by u.name;
 
 -- show user name and product ordered
  
  select u.name , o.product 
  from user9 u 
  join orders o 
  on u.id = o.user_id ;
  
  -- show user name and order amount 
  
  select u.name , count(o.amount)
  from user9 u 
  join orders o 
  on u.id = o.user_id 
  group by u.name ;
 
  select * from orders;
 -- find users who placed orders after 2026-02-01
 
select u.name , o.order_date 
from user9 u 
join orders o 
on u.id = o.user_id 
where o.order_date > '2026-02-01';

select * from user9;
-- Find products ordered by users from Delhi
select u.name , o.product
from user9 u 
join orders o 
on u.id = o.user_id 
where u.city = 'delhi' ;

-- find total amount spent by each user 

select u.name , sum(o.amount) as total_spend 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name ;


-- Left join 

-- show all users and their orders 

select u.name , o.product
from user9 u 
left join orders o 
on u.id = o.user_id;


-- find users who did not place any orders 

select u.name 
from user9 u 
left join orders o 
on u.id = o.user_id 
where o.id is null;

-- count orders for each user 

select u.name , count(o.product)
from user9 u 
left join orders o 
on u.id = o.user_id 
group by u.name ;


-- show users and their last order date 
select * from orders;
select u.name , max(o.order_date) as last_orderDate
from user9 u 
left join orders o 
on u.id = o.user_id 
group by u.name ;

-- show users and total amount spent (including users with no order )
select u.name , sum(o.amount) as total_amount_spent 
from user9 u 
left join orders o 
on u.id = o.user_id 
group by u.name ;


--- Right join 

-- show all orders and the user who placed them 

select  o.product ,u.name 
from user9 u 
right join orders o 
on u.id = o.user_id;

-- find order details for laptop purchases 

select u.name , o.product ,o.amount 
from user9 u 
right join orders o 
on u.id = o.user_id 
where o.product = 'laptop';

-- find users who ordered more than one product 

select u.name , count(o.product) as total_product 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name 
having count(o.product) > 1;

-- find customers who never ordered any thing 

select u.name 
from user9 u 
left join orders o 
on u.id = o.user_id 
where o.user_id is null;


-- find user who spent most money 

select u.name , sum(o.amount) as total_spent 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name
order by total_spent desc 
limit 1;

-- find users who ordered more than one products 

select u.name 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name
having count(distinct o.product) >1 ;

-- find users who ordered laptop 

select u.name 
from user9 u 
join orders o 
on u.id = o.user_id 
where o.product ='laptop';

-- find users who never ordered any thing 

select u.name 
from user9 u 
left join orders o 
on u.id = o.user_id 
where o.id is null;

-- find the total revenue generated 

select sum(amount) as total_revenue  from orders ;

-- find total orderplaced by each user 

select u.name , count(o.product) as total_order 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name ;

-- find users who placed order after 2026 

select * from orders ;

SELECT u.name, max(o.order_date) AS first_order
FROM user9 u
JOIN orders o
ON u.id = o.user_id
GROUP BY u.name
HAVING max(o.order_date) > '2026-01-01';

-- find users whose order amount is above average 

select u.name ,o.amount
from user9 u 
join orders o 
on u.id = o.user_id 
where o.amount > (select avg(amount) from orders);

-- find product withh highest sales 

select product , sum(amount) as total_sales
from orders 
group by product
order by total_sales desc 
limit 1 ;
-- find latest order of each user 
select u.name , max(o.order_date) 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name ;

-- find first order of each user 

select u.name , min(o.order_date)
from user9 u 
left join orders o 
on u.id = o.user_id
group by u.name;

-- find users who placed order on march 
select * from orders;
select distinct u.name 
from user9 u 
join orders o 
on u.id = o.user_id 
where month(o.order_date) = 3;

-- find total money spent per city 

select u.city , sum(o.amount) as total_spent 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.city ;


-- find users who ordered the same product multiple times 

select u.name , count(o.product) 
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name 
having count(o.product) > 1;

-- find the second highest order amount 

select distinct amount from orders 
order by amount desc 
limit 1 offset 1 ;

-- find user whose total spending is avobe average spending 

select u.name , sum(o.amount) as total_spend
from user9 u 
join orders o 
on u.id = o.user_id 
group by u.name
having sum(o.amount) > (select avg(amount) from orders);




 
 
 
 


  
  
  
  
  
  




