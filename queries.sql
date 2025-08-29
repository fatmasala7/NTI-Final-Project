create database clean;
use clean;

-- Show all student data
  select * from student;

-- Display each instructor’s first name, last name, and email
  select First_name,Last_name, Email FROM instructor;

-- List all courses with their start and end dates
  select Title, Start_date, End_date FROM Courses;
  
-- Find courses with a capacity greater than 20
  Select * FROM Courses WHERE Course_capacity >20 ;

-- Get students who registered in 2025
  SELECT * FROM student WHERE Registration_date LIKE '%2025%';

-- List students and the courses they are enrolled in
SELECT 
    S.First_name, S.Last_name, C.Title
FROM 
    Course_Enrollment CE
JOIN student S ON CE.Student_ID = S.Student_ID
JOIN Courses C ON CE.Course_ID = C.Course_ID;

-- List each course with the instructor teaching it
SELECT 
    C.Title, I.First_name, I.Last_name
FROM 
    Courses C
JOIN instructor I ON C.Instructor_ID = I.Instructor_ID;

-- Show the names of instructors who are not teaching any courses

SELECT First_name, Last_name
FROM Instructor
WHERE Instructor_ID NOT IN (
    SELECT Instructor_ID FROM Courses
);

-- Find students who borrowed materials
SELECT 
    S.First_name, S.Last_name, M.Material_name, MB.Borrow_date
FROM 
    Material_borrowing MB
JOIN student S ON MB.Student_ID = S.Student_ID
JOIN Material M ON MB.Material_ID = M.Material_ID;

-- Count how many students are in the system
 SELECT COUNT(*) AS Total_Students FROM student;

-- Count how many courses each instructor is teaching
SELECT 
    Instructor_ID, count(*) AS Course_Count
FROM 
    Courses
GROUP BY Instructor_ID;

-- Find the maximum course capacity
SELECT MAX(Course_capacity) AS Max_Capacity FROM Courses;

-- List courses from newest to oldest by start date
SELECT * FROM Courses ORDER BY Start_date DESC;

-- List students who are not enrolled in any courses
SELECT * FROM student 
WHERE Student_ID NOT IN (
    SELECT Student_ID FROM Course_Enrollment
);

-- Get the names of all students who are enrolled in the course with the highest capacity
SELECT First_name, Last_name
FROM student
WHERE Student_ID IN (
    SELECT Student_ID
    FROM Course_Enrollment
    WHERE Course_ID = (
        SELECT Course_ID
        FROM Courses
        ORDER BY Course_capacity DESC
        LIMIT 1
    )
);

