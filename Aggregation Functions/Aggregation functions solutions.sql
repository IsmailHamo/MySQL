create database university_db;

use university_db;
create table students(
record_id int, student_id varchar(10),
course_id varchar(10),
department varchar(10),
exam_date date ,
grade decimal(5,2));

select * from students;

-- A- Basic Questions:
 -- 1- Query the totalnumber of records.
  select count(record_id) from students;
  
-- 2.Query the average grade of all students.

  select avg(grade) from students;
  
-- 3.Query the highest grade obtained.
select max(grade) from students;

-- 4. Query the lowest grade obtained.
select min(grade) from students;

-- 5- Query the number of distinct students.
select count(distinct student_id) from students;

-- 6- Query the average grade for each course.

  select course_id ,avg(grade) as avg_grade
  from students
  group by course_id;
  
-- 7- Query the number of students in each department.
select department, count(distinct student_id)
from students
group by department;

-- 8- Query the maximum grade for each course.
select course_id,max(grade) 
from students
group by course_id;

-- 9- Query the minimum grade for each department.

select department,min(grade) 
from students
group by department;

-- 10- Query the number of courses taken by each student.
select student_id , count(distinct course_id) as Num_courses
from students
group by student_id
order by  count(distinct course_id) desc;

-- B- Intermediate Questions:
-- 11- Query courses where the average grade is greater than 75.

select course_id ,avg(grade) avg_grade
from students
group by course_id
having avg(grade)>75;

-- 12- Query students who have taken more than 3 courses.
select student_id , count(distinct course_id) as Num_courses
from students

group by student_id
having count(distinct course_id) >3;

-- 13- Query departments where the average grade is less than 65.
 select department, avg(grade) as avg_grade
 from students
 group by department
 having avg(grade)<65;
 
-- 14- Query students whose maximum grade is 100.

select student_id,max(grade) max_grade
from students
group by student_id
having max_grade=100;

-- C- Advanced Questions:
-- 15- Query students who have taken at least 4 courses and whose average grade is greater than 80

select student_id,count( distinct course_id)num_courses,avg(grade) avg_grad
from students
group by student_id
having num_courses>3 and avg_grad >80;

-- 16- Query departments where the maximum grade is at least twice the average grade.

select department ,max(grade) max_grade , avg(grade) avg_grade
from students 
group by department
having max(grade)>= 2 * avg(grade);

-- 17- Query students whose lowest grade is greater than 70.
select student_id,min(grade) min_grade
from students
group by student_id
having min(grade) >70;
