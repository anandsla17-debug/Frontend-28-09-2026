-- connect two sql=>result sub query;
use mysqllearning25;

select max(staff_salary) from staff_table;

select * from staff_table 
where staff_salary=(select max(staff_salary) from staff_table);
select * from staff_table 
where staff_doj =(select staff_doj from staff_table order by staff_doj desc limit 1);
select staff_doj from staff_table order by staff_doj limit 1;

select * from staff_table 
where staff_salary=(select min(staff_salary) from staff_table);

set sql_safe_updates=0;
-- update  min salary name update using sub query
update staff_table set staff_name ="leena"
 where staff_salary=(select min(staff_salary) 
 from(select staff_salary from staff_table) as salary);
 
 update staff_table set staff_salary=staff_salary+10000
 where staff_doj=(select staff_doj
 from (select staff_doj 
 from staff_table order by staff_doj desc limit 1) as doj);

delete from staff_table 
where staff_salary=(select max(staff_salary) from (select staff_salary from staff_table) as salary);

--  age high update phone =>123456789
