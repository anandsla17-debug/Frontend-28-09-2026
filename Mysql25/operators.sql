use staff_table;
-- filters => between, and, or ,not in, xor ,in 
-- between 1 to 10
select * from staff_table where id between 1 and 10;
select * from staff_table 
where staff_salary between 30000 and 40000;

-- in  mutli
select * from staff_table where id in (1,5,15);



-- not in
select * from staff_table where id not in (1,5,15);

-- and
select * from staff_table where id =1 and staff_salary=45000; 

-- or 
select * from staff_table where id =1 or staff_salary=40000;
-- xor
select * from staff_table where id=1 xor staff_salary=45000;


-- Logical Operators:  =,!=,<,>,<=,>=
select * from staff_table where id!=1;
select * from staff_table where staff_salary>=40000;