-- store procedure is used to run multiple query 
-- in=> to provide, out=>display  ,inout=> to provide,display

-- users =>insert display =>in

use mysqllearning25;

delimiter //

create procedure
 users_in_view(in ids int,in usernames varchar(50), 
 in ages tinyint,in phonenos bigint,in salarys double)
 begin 
 insert into users(id,username,age,phoneno,salary) 
 value(ids,usernames,ages,phonenos,salarys);
 select * from users;
 end //
 delimiter ;
 -- run store procedures
 call users_in_view(35,"mic",24,256787673687,250000.00);
 
 -- update => username,age =>id , particular data display   where id=ids
 
 
 delimiter //
 create procedure 
 update_display(in ids int, in usernames varchar(50), out salarys double)
 begin
 update users set username=usernames where id=ids;
 select salary into salarys from users where id =ids;
 end //
 delimiter ;
 set sql_safe_updates=0;
 
 call update_display(35,"joe",@salarys);
 select @salarys;
 
 
 drop procedure update_display;
 
 
 -- inout =>to provide ,to get
 
 -- salary previous+ new salary
 
 
 delimiter //
 
 create procedure add_salary(in ids int, inout salarys double)
 begin
 update users set  salary=salary+salarys where id=ids;
 select salary into salarys from users where id =ids;
 end //
 delimiter ;
 
 set @salarys=10000;
call add_salary(35,@salarys);
select @salarys;

