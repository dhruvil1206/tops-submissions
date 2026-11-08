
USE school_db;

-- 1. Promote students from 9A to 10A

UPDATE students
SET class = '10A'
WHERE class = '9A';

SELECT * FROM students
WHERE class = '10A';


-- 2. Correct one student's city

UPDATE students
SET city = 'Gandhinagar'
WHERE roll_no = 2;

SELECT * FROM students
WHERE roll_no = 2;


-- 3. Add 5 grace marks to one marks row

UPDATE marks
SET marks_obtained = marks_obtained + 5
WHERE marks_id = 1;

SELECT * FROM marks
WHERE marks_id = 1;
