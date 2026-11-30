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

