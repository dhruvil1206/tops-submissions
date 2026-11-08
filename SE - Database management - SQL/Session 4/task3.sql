
USE school_db;

-- 1. Average marks per subject

SELECT 
    subject_id,
    AVG(marks_obtained) AS average_marks
FROM marks
GROUP BY subject_id;


-- 2. Total marks per student, highest first

SELECT 
    roll_no,
    SUM(marks_obtained) AS total_marks
FROM marks
GROUP BY roll_no
ORDER BY total_marks DESC;


-- 3. Number of marks rows per subject

SELECT 
    subject_id,
    COUNT(*) AS total_records
FROM marks
GROUP BY subject_id;
