-- topics coverd in all queries 
-- SELECT and FROM
-- WHERE conditions
-- AND, OR, NOT
-- BETWEEN and IN
-- LIKE and wildcards
-- ORDER BY and LIMIT
-- DISTINCT and aliases
-- Aggregate functions
-- GROUP BY and HAVING
-- Subqueries and advanced filtering
use sql_pratice;
create table student(
    student_id int,
    student_name varchar(20),
    age int,
    city varchar(20),
    marks int
);
show tables;
describe student;

insert into student
(student_id,student_name,age,city,marks)
VALUES
(1, 'Rahul', 21, 'Pune', 85),
(2, 'Priya', 22, 'Mumbai', 90),
(3, 'Amit', 20, 'Nashik', 75),
(4, 'Sneha', 21, 'Pune', 92),
(5, 'Rohan', 23, 'Delhi', 65),
(6, 'Neha', 20, 'Mumbai', 88),
(7, 'Karan', 22, 'Nashik', 70),
(8, 'Pooja', 21, 'Delhi', 95),
(9, 'Arjun', 24, 'Pune', 55),
(10, 'Anjali', 19, 'Mumbai', 80);

select*from student;
select count(*)as total_student
from student;

-- 1	Display all records from students.
select*from 
student;
-- 2	Display only student names.
select student_name
from student;
-- 3	Display student names and ages.
select student_name,age
from student;
-- 4	Display student IDs and marks.
select student_id,marks
from student;
-- 5	Display student names and cities.
select student_name,city
from student;
-- 6	Count total students.
select count(*)total_student
from student;
-- 7	Display the structure of students.
describe student;
-- 8	Display all tables in the database.
show tables;
-- 9	Display the first 5 student records.
select*from 
student
limit 5;
-- 10	Display student names in alphabetical order.
select student_name
from student
ORDER BY student_name ASC;
-- 11	Display students who belong to Pune.
select*from 
student 
where city='pune';
-- 12	Display students who belong to Mumbai.
select*from 
student
where city='mumbai';
-- 13	Display students who are older than 20 years.
select*from 
student 
where age>20;
-- 14	Display students whose marks are greater than 80.
select*from 
student 
where marks>80;
-- 15	Display students whose marks are less than 70.
select*from 
student
where marks<70;
-- 16	Display students whose age is exactly 21.
select*from 
student
where age=21;
-- 17	Display students who scored exactly 90 marks.
select*from
student
where marks=90;
-- 18	Display all unique cities from the students table.
select DISTINCT city from student;
-- 19	Find the highest marks in the students table.
select MAX(marks) as maximum_marks
from student;
-- 20	Find the lowest marks in the students table.
SELECT MIN(marks) as minimum_marks
from student;


-- A. AND, OR, NOT operators
-- 21. Display students who belong to Pune and have marks greater than 80.
select*from student
where city='pune' AND marks>80;
-- 22. Display students who are older than 20 and belong to Mumbai.
select*from student
where age>20 AND city='mumbai';
-- 23. Display students who have marks of at least 80 and age less than or equal to 21.
select*from student
where
marks>=80 AND age>=21;
-- 24. Display students who belong to either Pune or Mumbai.
select*from
student
where city='pune'or'mumbai';
-- 25. Display students who have marks below 60 or above 90.
select*from 
student
where marks<60 or marks>90;

-- 26. Display all students who do not belong to Pune.
SELECT*from 
student
WHERE NOT city='pune';
-- 27. Display all students whose age is not 21.
select*from 
student
where NOT age=21;

-- B. BETWEEN and IN operators
-- 28. Display students whose age is between 20 and 22.
SELECT*from 
student
where age between 20 and 22; 
-- 29. Display students whose marks are between 70 and 90.
select*from 
student
where marks between 70 and 90;
-- 30. Display students who belong to Pune or Mumbai using the IN operator.
select*from 
student
where city in('pune','mumbai');
-- 31. Display students who do not belong to Delhi or Nashik using NOT IN.
select*from 
student
where city not IN('delhi','nashik');
-- 32. Display students whose age is either 19 or 24.
select*from 
student 
where age IN(19,24);
-- 33. Display students whose marks are not between 60 and 85.
select*from 
student
WHERE marks NOT BETWEEN 60 and 85;

-- C. LIKE operator
-- 34. Display students whose names start with A.
select*from 
student
where student_name LIKE'A%';
-- 35. Display students whose names end with a.
select*from 
student
where student_name LIKE'%a';

-- 36. Display students whose names contain an.
select*from 
student
where student_name LIKE'%an%';
-- 37. Display students whose second letter is a.
select*from 
student
where student_name like'_a%';
-- D. ORDER BY and LIMIT
-- 38. Display all students in descending order of marks.
select*from
student
ORDER BY marks DESC;
-- 39. Display students sorted by age in ascending order and marks in descending order.
select*from 
student 
ORDER BY age ASC,marks DESC;
-- 40. Display the top 3 students with the highest marks.
select*from 
student
order by marks DESC
limit 3;
-- 41. Display only student names and their marks.
select student_name,marks
from student;
-- 42. Display student names and their ages.
select student_name,age
from student;
-- 43. Display student names, cities, and marks.
select student_name,city,marks
from student;
-- 44. Display all student records but show only the first 5 rows.
select*from 
student
limit 5;

-- 45. Display student names with the column heading Name.
select student_name AS name
from student;
-- 46. Display marks with the column heading Total_Marks.
select marks AS total_marks
from student;
-- 47. Display student names and marks with headings Student and Score.
select student_name as student,marks as score
from student;

-- C. Calculations in SQL
-- 48. Display each student's marks increased by 5.
select student_name,marks,marks+5 as updated_marks
from student ;
-- 49. Display each student's marks multiplied by 2.
select student_name,marks,marks*2 as updated_marks
from student;
-- 50. Display each student's age after 5 years.
select student_name,age,age+5 as age_update_by5years
from student;
-- 51. Count the total number of students.
select COUNT(*)student
from student;
-- 52. Find the average marks of all students.
select AVG(marks) AS avg_marks
from student;
-- 53. Find the total marks of all students.
select sum(marks) AS sum_marks
from student;
-- 54. Find the highest marks.
SELECT MAX(marks) AS high_marks
from student;
-- 55. Find the lowest marks.
SELECT MIN(marks) AS low_marks
from student;
-- 56. Count how many students belong to Pune.
select COUNT(*) AS pune_student
from student
where city='pune';
-- 57. Display all unique cities.
select DISTINCT city 
from student;
-- 58. Count the number of unique cities.
SELECT COUNT(Distinct city) AS unique_cities
from student;

-- 59. Find the average age of students.
select avg(age)from student;
-- 60. Find the difference between the highest and lowest marks.
select max(marks)-min(marks) as marks_diff
from student;
-- 61. Display students whose marks are greater than the average marks of all students.
select*from 
student
where marks>(select avg(marks)from student);
-- 62. Display students whose age is greater than the average age.
select*from
student
where age>(select avg(age)from student);
-- 63. Find the total number of students in each city.
select city,count(*) AS total_students
from student 
GROUP BY city;
-- 64. Find the average marks for each city.
select city,avg(marks) AS average_marks
from student
GROUP BY city;
-- 65. Find the highest marks in each city.
SELECT city,max(marks) AS high_marks
from student
GROUP BY city;
-- 66. Find the lowest marks in each city.
SELECT city,min(marks) AS low_marks
from student
GROUP BY city;
-- 67. Display cities having more than 2 students.
SELECT city,count(*) AS total_marks
from student
GROUP BY city 
HAVING COUNT(*)>2;
-- 68. Display cities where the average marks are greater than 80.
SELECT city,avg(marks) AS avg_marks
from student
GROUP by city 
having AVG(marks)>80;
-- 69. Display the total marks obtained by students in each city.
SELECT city,sum(marks) AS total_marks 
From student
GROUP BY city ;

-- 70. Display the number of students in each age group (same age).
select age,count(*) AS same_age
from student
GROUP BY age;
-- 71. Display students in ascending order of their names.
SELECT*from 
student
ORDER  BY student_name ASC;
-- 72. Display students in descending order of their ages.
SELECT*from
student
ORDER BY student_name DESC;
-- 73. Display the top 5 students according to marks.
SELECT*from 
student
ORDER BY marks DESC
limit 5;
-- 74. Display the bottom 3 students according to marks.
SELECT*from 
student
ORDER BY marks ASC
LIMIT 3;
-- 75. Display the second-highest marks.
SELECT DISTINCT marks
from student
ORDER BY marks DESC
LIMIT 1 OFFSET 1;
-- 76. Display the second-lowest marks.
SELECT DISTINCT marks
from student
ORDER BY marks ASC
LIMIT 1 OFFSET 1;
-- 77. Display students whose names contain the letter a and whose marks are greater than 75.
SELECT*from student
WHERE student_name LIKE'%a%'
AND marks>75;
-- 78. Display students who belong to Pune or Nashik and have marks greater than 70.
SELECT*from student
where city IN ('pune','nashik')
AND marks>70;
-- 79. Display students whose age is between 20 and 23, sorted by marks in descending order.
SELECT*from student
where age BETWEEN 20 AND 23
ORDER BY marks DESC;

-- 80. Display the top 2 highest-scoring students from Mumbai.
SELECT*from student
where city='mumbai'
ORDER BY marks DESC
limit 2;


-- A. Filtering and conditions
-- 81. Display students who belong to Mumbai and have marks greater than 85.
select*from student
where city='mumbai'
AND marks>85;
-- 82. Display students whose age is below 22 and marks are above 75.
select*from student
WHERE age<22
AND marks>75;

-- 83. Display students who belong to Pune, Mumbai, or Delhi.
SELECT*from student
where city IN ('pune','mumbai','delhi');
-- 84. Display students whose marks are not between 70 and 90.
SELECT*from student
where marks NOT BETWEEN 70 AND 90;
-- 85. Display students whose names start with the letter S.
SELECT*from student
where student_name LIKE'S%';
-- B. Aggregate functions
-- 86. Find the total number of students from each city.
select city,count(*) AS total_student
from student
GROUP BY city ;
-- 87. Find the average marks of students from Mumbai.
SELECT city,avg(marks) AS avg_student
from student
WHERE city='mumbai';
-- 88. Find the highest marks obtained by students from Pune.
select city,max(marks) AS high_marks
from student
where city='pune';
-- 89. Find the total marks obtained by students from Delhi.
select city,sum(marks) AS total_marks
from student
where city='delhi';
-- 90. Count how many students scored more than 80 marks.
SELECT count(*) AS count_student
from student
where marks>80;
-- C. GROUP BY and HAVING
-- 91. Display cities having at least 2 students.
select city,count(*) AS total_student
from student
GROUP BY city 
HAVING count(*)>=2;
-- 92. Display cities where the average age is greater than 20.
select city, AVG(age) AS avg_age
from student
GROUP BY city
having AVG(age)>20;
-- 93. Display cities where the highest marks are greater than 90.
select city, MAX(marks) AS high_marks 
from student
GROUP BY city
having MAX(marks)>90;
-- 94. Display age groups having more than one student.
SELECT age,count(*) AS count_age
FROM student
GROUP BY age 
having count(*)>1;
-- D. Subqueries and advanced filtering
-- 95. Find students who scored exactly the highest marks in the table.
select *from student
WHERE
marks=(select MAX(marks) from student);
-- 96. Find students who scored below the average marks.
SELECT*from student
where 
marks<(select AVG(marks)from student);
-- 97. Find the third-highest distinct marks.
SELECT DISTINCT marks
from student
ORDER BY marks DESC
LIMIT 1 OFFSET 2;
-- 98. Find students who have the same marks as another student.
SELECT *
FROM student
WHERE marks IN (
    SELECT marks
    FROM student
    GROUP BY marks
    HAVING COUNT(*) > 1
);
-- E. Mixed SQL challenges
-- 99. Display the top 3 students from Pune and Mumbai based on marks.
select*from student
where city IN('mumbai'and'pune')
ORDER BY marks desc
limit 3;
-- 100. Display the student with the highest marks from each city.
select city,max(marks) as high_marks
from student
group by city;