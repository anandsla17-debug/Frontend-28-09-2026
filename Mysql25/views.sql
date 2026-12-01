-- views table structure =>select=> aggrealtion ,operator,windows, join ..

use mysqllearning25;

create view users_counts as select count(*) from users;

-- only i display particular salary 
create view users_salarys as select salary from users;
select * from users_salarys;

select * from users_counts;
-- edit views
create or replace view users_salarys 
as select salary,username from users;