use mysqllearning25;
-- join =>two or more tables connect =>result
-- without foreign key
create table teacher1(
subjectname varchar(100) ,
staffname varchar(100),
yearofexperience tinyint);

create table student1(
studentid int primary key,
studentname varchar(50),
studentmark tinyint,
studentsubject varchar(50)

);
-- teacher
insert into teacher1(subjectname,staffname,yearofexperience) 
values("maths","harish",2),
("cs","kumar",4),
("english","joe",3);

insert into teacher1(subjectname,staffname,yearofexperience) 
values("tamil","karthik",4),
("social","rani",8);
-- student
insert into student1(studentid,studentname,studentmark,studentsubject)
values(23,"harish",50,"maths"),
(34,"mic",80,"english");
insert into student1(studentid,studentname,studentmark,studentsubject)
values(78,"kumar",60,"maths"),
(89,"anitha",80,"english"),
(56,'praveen',90,"tamil");

-- join inner join,left join,right join,
-- full join(not support),cross join ,self join(same table)

select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher1 as t1 inner join  
student1 as s1 on t1.subjectname=s1.studentsubject;

select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher1 as t1 left join  
student1 as s1 on t1.subjectname=s1.studentsubject;
select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher1 as t1 right join 
 student1 as s1 on t1.subjectname=s1.studentsubject;
 
 -- cross join
 select t1.subjectname,t1.staffname,t1.yearofexperience,
 s1.studentid,s1.studentname,s1.studentmark,s1.studentsubject 
 from teacher1 as t1 cross join student1 as s1 order by studentname;
 
 -- full join
 select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher as t1 left join  
student1 as s1 on t1.subjectname=s1.studentsubject 
union
 select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher1 as t1 right join  
student1 as s1 on t1.subjectname=s1.studentsubject ;

 
 
 
