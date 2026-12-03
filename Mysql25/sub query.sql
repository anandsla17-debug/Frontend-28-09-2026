-- connect two sql=>result sub query;
use mysqllearning25;

select max(staff_salary) from staff_table;

select * from staff_table 
where staff_salary=(select max(staff_salary) from staff_table);
select * from staff_table 
where staff_doj =(select staff_doj from staff_table order by staff_doj limit 1);
select staff_doj from staff_table order by staff_doj limit 1;