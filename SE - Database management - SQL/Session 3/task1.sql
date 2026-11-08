
USE school_db;

INSERT INTO students (roll_no, name, class, city, email)
VALUES
(1, 'Rahul', '9A', 'Ahmedabad', 'rahul@gmail.com'),
(2, 'Priya', '9B', 'Surat', 'priya@gmail.com'),
(3, 'Amit', '9A', 'Mumbai', 'amit@gmail.com'),
(4, 'Neha', '9B', 'Pune', 'neha@gmail.com'),
(5, 'Karan', '9A', 'Delhi', 'karan@gmail.com'),
(6, 'Pooja', '9B', 'Jaipur', 'pooja@gmail.com'),
(7, 'Rohan', '9A', 'Vadodara', 'rohan@gmail.com'),
(8, 'Sneha', '9B', 'Rajkot', 'sneha@gmail.com');

INSERT INTO subjects (subject_id, subject_name, max_marks)
VALUES
(1, 'Maths', 100),
(2, 'Science', 100),
(3, 'English', 100),
(4, 'Hindi', 100),
(5, 'Social Science', 100);

SELECT * FROM students;

SELECT * FROM subjects;
