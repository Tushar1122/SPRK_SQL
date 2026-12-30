

use school;

show tables;

select * from products;
select * from students;

select * from students
order by maths desc
limit 7;

select * from students
where maths >= 35;

select * from students
where maths >= 90;

select * from students
where address = 'Pune';

select * from students
where address = '';

select * from information_schema.tables
where table_name = "Students";

select * from students
where english >= 85
and maths >= 85 and science >= 85;

select * from students
where english >= 65 
or maths >= 75;

select * from students
where standard = 3 or standard = 8
or standard = 5;

select * from students
where standard in(3,5,8);

select * from students
where standard not in(3,5,8);

select * from students
where standard <> 3 and standard <> 5 and standard <> 8;

select * from students
where maths >= 56 and maths <= 64;

select * from students
where address = "Pune" and standard = 4;

select * from students
where standard = 4 and division = 'B';

select * from students
where (standard = 3 and division = 'C')
or
(standard = 9 and division = 'B');


select * from students
where DOB >= '2005-01-01' and standard = 9 and division = 'B'
or
DOB <= '2005-01-01' and standard = 8 and division = 'C';

select * from students
where sname like 'A%';

select * from students
where sname like 'A_T%';

select * from students
where sname like '%OO%';

select * from students
where sname like '%A%A%A%';

select sname,english,maths,science,
english +maths + science from students;

select sname as Student_Name,english,maths,science,
english +maths + science as total from students;

select sname as Student_Name,english,maths,science,
english +maths + science as total from students
where total >= 200;

select sname as Student_Name,english,maths,science,
english +maths + science as total from students
where english + maths + science >= 200;

select sname as Student_name, english, maths,science,
english + maths + science as total,
((english + maths + science)/300) * 100 as percentage from students
where ((english + maths + science)/300) * 100 >= 80;

select * from students
where (english >= 35 and maths >= 35 and science <= 35)
or
(english >= 35 and maths <= 35 and science >= 35)
or
(english <= 35 and maths >= 35 and science >= 35);

select * from students
where sname like '_n__o%';

select * from students
where (english + maths + science)/3 >= 80;

select * from students where roll = 3;


set sql_safe_updates = 0;

update students
set english = 85
where roll = 3;

set sql_safe_updates = 1;

select * from students 
where roll = 3;

set sql_safe_updates = 0;

update students
set maths = 56, standard = 10, division = 'C'
where roll = 3;

set sql_safe_updates = 1;

set sql_safe_updates = 0;
delete from students
where roll = 3;
set sql_safe_updates = 1;

select * from students
where roll = 3;

set sql_safe_updates = 0;

update students
set english = null
where roll in(5,45,876,342,1201,1056);

set sql_safe_updates = 0;


select * from students
where english is null;

select * from students
where english is null;

select * from students
where english >= 20 and english <= 40;

select * from students
where english between 20 and 40;


/* 
Create table with constraints - limitations
Constraints are used to validate data (prevent incorrect data)
1) Primary key : data in the column cannot be null, must be unique, Only 1 primary key per table
2) Not null : Data can be repeated but cannot be null
3) Unique : 
4) Default : 
5) Check :

*/


create table products
(
	pid int primary key,
    pname varchar(20) not null,
    supp_email varchar(50) unique not null,
    price decimal(10,2) default 100,
    weight decimal(10,2) check(weight between 0 and 200)
);    





