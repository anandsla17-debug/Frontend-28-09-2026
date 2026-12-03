use mysqllearning25;
-- predefine function 
select concat("staffname"," ",staff_name," ","staff_salary"," ",staff_salary)
from staff_table;
select length(staff_name) from staff_table;
select floor(rand()*5+1);
select * from staff_table where id=floor(rand()*5+1);
select now();
select date(now());
select time(now());
select repeat(staff_name,10) from staff_table;
select replace(staff_name,"n","-") from staff_table;


-- function 
-- two type deterministic  and non deterministic

-- user define =>deterministic it will be provide same result
delimiter //
create function displayparticulardata(ids int)
returns varchar(255)
deterministic
begin
declare result varchar(255); -- value assigned
select concat("staff_name ",staff_name,"staff_salary ",
staff_salary,"name length ",length(staff_name)) into result
from staff_table where id=ids;
return result;
end //
delimiter ;

select displayparticulardata(id) from staff_table;

