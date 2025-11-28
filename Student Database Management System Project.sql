Student Database Management System using MySQL

CREATE DATABASE student_enrollment;
USE student_enrollment;
CREATE TABLE students (
    stud_id INT PRIMARY KEY,
    stud_name VARCHAR(50) NOT NULL,
    department VARCHAR(30) CHECK (department IN ('CSE','IT','ECE','EEE')),
    email VARCHAR(50) UNIQUE
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 6),
    faculty_name VARCHAR(50),
    salary int
);
CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    stud_id INT,
    course_id INT,
    grade CHAR(1) CHECK (grade IN ('A','B','C','D','E')),
    FOREIGN KEY (stud_id) REFERENCES students(stud_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO students VALUES
(101, 'kalavathi', 'IT', 'akhila01@gmail.com'),
(102, 'akshaya', 'CSE', 'chitra23@gmail.com'),
(103, 'jyoshna', 'ECE', 'hema34@gmail.com'),
(104, 'gayathri', 'IT', 'greeshma45@gmail.com'),
(105, 'Thanuja', 'EEE', 'thanuja56@gmail.com');
INSERT INTO courses VALUES
(201, 'Database Systems', 4, 'Ramesh'),
(202, 'Python Programming', 3, 'Kavya'),
(203, 'Networks', 3, 'Rajesh'),
(204, 'Data Structures', 4, 'Nithya');
INSERT INTO enrollments(stud_id, course_id, grade) VALUES
(101, 201, 'A'),
(102, 202, 'A'),
(102, 203, 'B'),
(103, 201, 'A'),
(104, 204, 'C');
select * from students;
select * from courses;
select * from enrollments;

OPERATORS(=,<>,<,>,<=,>=,IN,NOTIN,BETWEEN,NOT BETWEEN,AND/OR,LIKE)
select * from students where stud_id=103;
select * from enrollments where stud_id>102;
select * from courses where course_id<202;
select * from students where stud_id in (101,102,104);
select * from courses where course_id not in (201,204);
select stud_name from students where stud_id between 101 and 103;
select stud_name,stud_id from students where stud_name='kalavathi' or stud_id=101;
select * from students where stud_name like'%k%';

SORTING DATA(ASC,DESC)
select * from students order by stud_id asc;
select * from courses order by course_id desc;

CASE MANIPULATION(UPPER,LOWER)
select stud_name,upper(stud_name)as upper from students;
select course_name,lower(course_name)as lower from courses;

CHARACTER MANIPULATION(LENGTH,REVERSE,CONCAT,REPLACE,SUBSTR,INSTR,LPAD,RPAD,LTRIM,RTRIM)
select stud_name,length(stud_name)as length from students;
select credits,reverse(credits)as reverse from courses;
select concat(s.stud_name,c.course_id,e.enroll_id)from students s,courses c,enrollments e;              
select course_name,substr(course_name,1,3)as substr from courses;
select course_name,instr(course_name,'k')as instr from courses;
select stud_name,Lpad(stud_name,13,'*')from students;         
select course_name,rpad(course_name,20,'*')from courses;
select stud_name,ltrim(stud_name)from students;
select course_name,rtrim(course_name)from courses;

DDL(Create,ALTER,RENAME,DROP,TRUNCATE)
alter table students add salary int;             
select * from students;

DML(INSERT,UPDATE,DELETE)
update students set salary=10340.46 where stud_id=101;
update students set salary=20032.86 where stud_id=102;
update students set salary=32098.56 where stud_id=103;
update students set salary=48042.26 where stud_id=104;
update students set salary=50010.96 where stud_id=105;


AGGREGATE(MAX,MIN,AVG,COUNT,SUM)
select max(salary) from students;
select min(salary) from students;
select avg(salary) from students;
select count(salary) from students;
select sum(salary) from students;
select stud_id,count(*)
from students
group by stud_id;
select course_id,count(*)
from courses
where course_id in(201,203,204)
group by course_id having count(*)>201;

NUMBER FUN(ROUND,TRUNCATE,FLOOR,CEIL,MOD)
select round(salary)from students;
select trunc(salary) from students;
select floor(salary) from students;
select ceil(salary)from students;
select mod(salary,2)from students;
select * from students;
select * from enrollments;
select * from courses;

JOINS(INNER,LEFT,RIGHT,CROSS,SELF JOIN,)

SELECT s.stud_name, c.course_name, e.grade
FROM students s
INNER JOIN enrollments e ON s.stud_id = e.stud_id
INNER JOIN courses c ON e.course_id = c.course_id;

SELECT s.stud_name, c.course_name, e.grade
FROM students s
LEFT JOIN enrollments e ON s.stud_id = e.stud_id
LEFT JOIN courses c ON e.course_id = c.course_id;

SELECT c.course_name, s.stud_name, e.grade
FROM courses c
RIGHT JOIN enrollments e ON c.course_id = e.course_id
RIGHT JOIN students s ON e.stud_id = s.stud_id;

select stud_name,course_name 
from students,courses;

SELECT 
    s1.stud_name AS Student1,
    s2.stud_name AS Student2,
    s1.department
FROM students s1
JOIN students s2
    ON s1.department = s2.department
    AND s1.stud_id < s2.stud_id;

GENERAL FUN(DECODE,CASE)
select * from students;
select * from courses;
select *from enrollments;
select stud_id,case
when stud_id=105 then 'ece'
when stud_id in (103,104,105)then
'cs'
when stud_id between 101 and 102 then 
'it'
end 
as stud_name from student 
order by stud_id; 

ANALYTICS FUN(RANK,DENSE RANK,LEAD,LAG,ROW NUMBER)
select salary,rank() over(order by salary)from students;
select salary,dense_rank() over(order by salary desc) from students;
select stud_name,lead(stud_name)over(order by stud_name)from students;
select stud_name,lag(stud_name)over(order by stud_name)from students;
select stud_id,stud_name,row_number() over (order by stud_id)from students;

VIEW(SIMPLE,COMPLEX,MATERAILZED VIEW)
select * from students
where stud_id between 103 and 105
order by stud_id;

select s.stud_id,c.course_id,e.grade
from students s,courses c,enrollments e
where s.stud_id=e.stud_id
and c.course_id=e.course_id;

null(null,ifnull,isnull,notnull)

select * from students;
select * from students where stud_id is null;
select stud_id,stud_name,ifnull(stud_id,103)as department from students;
select course_id,coalesce(course_id,203)as course_name from courses;

SUBQUERIES(SINGLE,MULTI-ROW,MULTI COLUMN,CORRELATED,NON-CORELATED,SCALER)

select * from students;
select max(salary) from students;
select * from students where 
salary=(select max(salary) from students);

select * from students
where stud_id in(select stud_id from students where department='IT');

select * from students where(stud_id,salary)in 
(select stud_id,min(salary)
from students group by 
stud_id);

select course_name from 
courses c where course_id in 
(select course_id from enrollments
where course_id=c.course_id);

select stud_name,salary
from students
where salary > (select avg(salary) from 
students where stud_id=101);

select stud_name,salary,
(select avg(salary) from students)
from students;

DATE,TIME
select year('2025-11-10');
select month('2025-11-10');
select day('2025-11-10');
select hour('2025-11-10 9:14:09');
select minute('2025-11-10 9:14:09');
select second('2025-11-10 9:14:09');
select extract(year from '2025-11-10 9:14:09')as new_year;
select extract(year from '2025-11-10 9:14:09')as new_month;
select extract(year from '2025-11-10 9:14:09')as new_day;
select datediff('2025-09-10','2025-11-08');
select timediff('9:23:05','9:36:09');
alter table students drop column DOB;
alter table students add DOB date;
select * from students;
update students set DOB='2002-11-28' where stud_id=101;
update students set DOB='2004-07-09' where stud_id=102;
update students set DOB='2002-12-14' where stud_id=103;
update students set DOB='2002-03-04' where stud_id=104;
update students set DOB='2002-05-23' where stud_id=105;

select date_add(DOB,interval 7 day)as new_date from students;
select DOB - interval 10 day as new_date from students;
select * from students;
Having
select stud_id,max(salary)
from students
where stud_id=101
group by stud_id
having max(salary);
Exists
select course_id from courses
where exists
(select * from enrollments where 
course_id=course_id);
notexists
select course_id from courses
where not exists
(select * from enrollments where 
course_id=course_id);
any
select stud_name,salary from students 
where salary > any(select salary from students where stud_id=101);
select stud_name,salary from students 
all
where salary > all(select salary from students where stud_id=101);
select distinct stud_id from students;

select * from students;
create table students_audit 
(stud_id int,operation varchar(10),updatedate datetime);

TRIGGERS 
delimiter $$
create trigger trg2_students_audit 
after insert
on students
for each row
begin
insert into students_audit(stud_id,operation,updatedate)
values(new.stud_id,'insert()',now());
end $$
delimiter ;
drop table students_audit;
select * from students_audit;

SET OPERATIONS(UNION,UNION ALL,INTERSECT)
create table customer(
   cust_id int,
   cust_name varchar(20)
   );
create table customer1(
cust_id int,
cust_name varchar(20)
);
insert into customer 
values
(101,'kala'),
(102,'hema'),
(201,'akshaya');
insert into customer1
values
(201,'akshaya'),
(202,'jyoshna');
select * from customer;
select * from customer1;
select * from customer union
select * from customer1;
select * from customer union all
select * from customer1;
select * from customer1 except
select * from customer;
select * from customer intersect
select * from customer1;

INDEX 

CREATE INDEX idx_student_name
ON students (stud_name);
SHOW INDEX FROM students;
select * from students;


STATEMENTS(INSERT,UPDATE,DELETE)
INSERT INTO students (stud_id, stud_name, department, email, salary)
SELECT stud_id + 10, stud_name, department, CONCAT('copy_', email), salary
FROM (SELECT * FROM students) AS temp;
SELECT * FROM students;
	
UPDATE students
SET salary = salary * 10
WHERE stud_id IN (
    SELECT stud_id FROM (
        SELECT stud_id FROM students WHERE salary = 10000
    ) AS temp
);
select * from students;

delete from students where stud_id=111 limit 1;
truncate table students;
drop table students;

STORED PROCEDURE

DELIMITER //

CREATE PROCEDURE kalaemployee()
BEGIN
  select * from students;
END //

DELIMITER ;

-- Execute
CALL kalaemployee();

DELIMITER //

CREATE PROCEDURE kalaemployeebyid(kala_id1 int)
BEGIN
  select stud_name from students where stud_id=kala_id1;
END //

DELIMITER ;

-- Execute
CALL kalaemployeebyid(101);
drop procedure kalaemployeebyid;

CREATE TABLE employees1 (
   emp_id INT PRIMARY KEY,
   emp_name VARCHAR(100),
   salary DECIMAL(10,2)
) COMMENT = 'This table stores employee information';
SHOW TABLE STATUS LIKE 'employees1';

create user

create user 'aana1@localhost'
identified by 'mypassword';

GRANT SELECT ON employee.employee_details TO 'aana1@localhost';
SHOW GRANTS FOR 'aana1@localhost';
REVOKE SELECT ON employee.employee_details FROM 'aana1@localhost';



GRANT all privileges ON employee.* to  'aana@localhost';
REVOKE all privileges ON employee.* FROM 'aana@localhost';
GRANT all privileges ON employee.* to  'aana@localhost' with grant option;

SELECT * 
FROM students
WHERE REGEXP_LIKE(stud_name, '^S[a-z]+');

CREATE TABLE MAIL_(EMAIL VARCHAR(50),PHONE_NUMBER VARCHAR(20));
INSERT INTO MAIL_(EMAIL,PHONE_NUMBER)
VALUES('aa123@gmail.com','91-9789999241'),
('bb123@yahoo.com','(044)2414563'),
('aaa@bbb@gmail.com','123.456,258');
SELECT * FROM MAIL_;

REGEXP_SUBSTR
REGEXP_SUBSTR(string,pattern,position,occurance)
SELECT REGEXP_SUBSTR(email, '[^@]+', 2, 1) AS username FROM mail_;

select * from mail_;

REGEXP_INSTR
SELECT REGEXP_INSTR(email, '[^@]+', 1, 1) AS username FROM mail_;
SELECT REGEXP_INSTR(email, '[^@]+', 1, 3) AS username FROM mail_;


REGEXP_REPLACE

SELECT REGEXP_REPLACE(phone_number, '[^0-9]', '') AS cleaned_phone_number 
FROM MAIL_;

REGEXP_COUNT 
SELECT email, REGEXP_COUNT(email, '[0-9]') AS digit_count FROM mail_;













