-- triggers =>
-- two type of triggers =>it will be have a before trigger  and after trigger different
use mysqllearning25;

delimiter //
create trigger before_insert
before insert on staff_table
for each row
begin
set new.staff_salary=new.staff_salary+4000;
end //
delimiter ;

insert into staff_table(id,staff_id,staff_salary) value(200,200,10000);



delimiter //
create trigger before_update
before update on staff_table
for each row
begin
set new.staff_salary=old.staff_salary+4000;
end //
delimiter ;

update staff_table set staff_name="anand v" where id=1;

create table update_name (
timing datetime,
sname varchar(50)
);

-- after  insert second name ,time and date maintain

delimiter //
create trigger after_trigger
after insert on staff_table
for each row
begin
insert into update_name( sname,timing) value(new.staff_name,now());
end //
delimiter ;
insert into staff_table(id,staff_id,staff_name,staff_salary) value(201,201
,"mic",10000);
