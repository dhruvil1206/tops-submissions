
USE school_db;

-- 1. Students of class 10A sorted by name

SELECT name, class
FROM students
WHERE class = '10A'
ORDER BY name ASC;


-- 2. Marks of 80 or more sorted highest first

SELECT roll_no, marks_obtained AS total_marks
FROM marks
WHERE marks_obtained >= 80
ORDER BY marks_obtained DESC;


-- 3. Three highest marks

SELECT roll_no, marks_obtained
FROM marks
ORDER BY marks_obtained DESC
LIMIT 3;


-- 4. Display all student names with alias

SELECT name AS student_name
FROM students;
