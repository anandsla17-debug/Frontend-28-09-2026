use mysqllearning25;
-- join =>two or more tables connect =>result
-- with foreign key and then without foreign key
create table teacher(
subjectname varchar(100) primary key,
staffname varchar(100),
yearofexperience tinyint);

create table student(
studentid int primary key,
studentname varchar(50),
studentmark tinyint,
studentsubject varchar(50),
constraint connectsubject  foreign key(studentsubject) references teacher(subjectname)

);
-- teacher
insert into teacher(subjectname,staffname,yearofexperience) 
values("maths","harish",2),
("cs","kumar",4),
("english","joe",3);

insert into teacher(subjectname,staffname,yearofexperience) 
values("tamil","karthik",4),
("social","rani",8);
-- student
insert into student(studentid,studentname,studentmark,studentsubject)
values(23,"harish",50,"maths"),
(34,"mic",80,"english");
insert into student(studentid,studentname,studentmark,studentsubject)
values(78,"kumar",60,"maths"),
(89,"anitha",80,"english"),
(56,'praveen',90,"cs");

-- join inner join,left join,right join,
-- full join(not support),cross join ,self join(same table)

select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher as t1 inner join  
student as s1 on t1.subjectname=s1.studentsubject;

select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher as t1 left join  
student as s1 on t1.subjectname=s1.studentsubject;
select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher as t1 right join 
 student as s1 on t1.subjectname=s1.studentsubject;
 
 -- cross join
 select t1.subjectname,t1.staffname,t1.yearofexperience,
 s1.studentid,s1.studentname,s1.studentmark,s1.studentsubject 
 from teacher as t1 cross join student as s1 order by studentname;
 
 -- full join
 select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher as t1 left join  
student as s1 on t1.subjectname=s1.studentsubject 
union
 select t1.subjectname,t1.staffname,t1.yearofexperience,s1.studentid,
s1.studentname,s1.studentmark,s1.studentsubject from teacher as t1 right join  
student as s1 on t1.subjectname=s1.studentsubject ;

 -- self => inner right left
select l1.studentid,l1.studentname,l1.studentmark,l1.studentsubject  
from student as l1  inner join student as r2 on  l1.studentmark<=r2.studentmark;
