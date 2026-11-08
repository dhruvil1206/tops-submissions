
USE school_db;

-- 1. Show first 5 marks records before changes

SELECT * FROM marks LIMIT 5;


-- 2. Insert one duplicate marks row

INSERT INTO marks (roll_no, subject_id, marks_obtained)
VALUES (1, 1, 90);


-- 3. Delete only one duplicate row

DELETE FROM marks
WHERE roll_no = 1
AND subject_id = 1
AND marks_obtained = 90
LIMIT 1;


-- 4. Delete all marks of student 5

DELETE FROM marks
WHERE roll_no = 5;


-- 5. Delete student 5

DELETE FROM students
WHERE roll_no = 5;


-- 6. Show first 5 marks records after changes

SELECT * FROM marks LIMIT 5;


-- 7. Check remaining students

SELECT * FROM students;
