-- Insert a new student

INSERT INTO students (roll_no, name, class)
VALUES (9, 'Dhruv', '10A');


-- Write the LEFT JOIN query

SELECT
    s.roll_no,
    s.name,
    s.class,
    m.marks_obtained
FROM students s
LEFT JOIN marks m
ON s.roll_no = m.roll_no
WHERE m.roll_no IS NULL;