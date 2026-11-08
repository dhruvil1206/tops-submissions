
USE school_db;

-- 1. Total marks of roll number 1

SELECT SUM(marks_obtained) AS total_marks
FROM marks
WHERE roll_no = 1;


-- 2. Average marks of subject 1

SELECT ROUND(AVG(marks_obtained), 2) AS average_marks
FROM marks
WHERE subject_id = 1;


-- 3. Count students in class 10A

SELECT COUNT(*) AS total_students
FROM students
WHERE class = '10A';
