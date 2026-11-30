-- windows function
-- row rank dense_rank ntile lead lag  count avg  max min sum 
-- eg -- sum(column) over(parition by column)
use mysqllearning25;
-- count
select *,count(staff_id) over()  as `total count` from staff_table;
select *,count(staff_role) over(partition by staff_role) from staff_table;
-- sum
select *,sum(staff_salary) over(partition by staff_role ) as `role based salary` from staff_table;
select *,sum(staff_salary) over(order by staff_name) from staff_table;
-- avg 
select *, avg(staff_salary) over(partition by staff_role) as `role based avg salary`
from  staff_table;


-- max
select *, max(staff_salary) 
over(partition by staff_role order by staff_salary desc) from staff_table;

-- min
select *, min(staff_salary) 
over(partition by staff_role order by staff_salary asc) from staff_table;

-- rank 
select *, rank() over(order by staff_salary desc) from staff_table;
-- dense_rank
select *, dense_rank() over( order by staff_salary desc) from staff_table;
-- row =>index
select *, row_number() over(order by staff_name asc) from staff_table;

-- ntile

select * , ntile(3) over(partition by staff_role) from staff_table;

-- lag select it display previous person data
 select *,lag(staff_salary) over( order by staff_salary desc) from staff_table;
 -- lead select it display next person data
  select *,lead(staff_salary) over( order by staff_salary desc) from staff_table;
  -- -------------------------
  
  -- aggration function =>having
  
  select min(staff_salary) ,staff_role from staff_table 
  group by staff_role having   min(staff_salary)=38000;
  select min(staff_salary) ,staff_role from staff_table 
  group by staff_role having   min(staff_salary)<38000;
  -- ------------
  
  -- distinct =>keyword
  select distinct(staff_role) from staff_table; -- remove duplicate
  
  -- like
  
  select * from staff_table where staff_name like 's%n%a';
  
  select * from staff_table where staff_salary like '5%';





