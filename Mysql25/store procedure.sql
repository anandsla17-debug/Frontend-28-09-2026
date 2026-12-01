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
 call users_in_view(34,"mic",24,256787673687,250000.00);
 
 -- update => username,age =>id , particular data display   where id=ids
 
 


