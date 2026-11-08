
USE tuition_fee_db;

-- Insert 5 students
INSERT INTO students (student_id, name, class, city)
VALUES
(1, 'Rahul', '10A', 'Ahmedabad'),
(2, 'Amit', '10B', 'Surat'),
(3, 'Priya', '11A', 'Vadodara'),
(4, 'Neha', '11B', 'Rajkot'),
(5, 'Karan', '12A', 'Ahmedabad');

-- Insert 3 courses
INSERT INTO courses (course_id, course_name, monthly_fee)
VALUES
(1, 'Python', 1500),
(2, 'Web Development', 2500),
(3, 'SQL', 800);

-- Insert 10 payments
INSERT INTO payments (student_id, course_id, amount, paid_on)
VALUES
(1, 1, 1500, '2026-01-05'),
(2, 2, 2500, '2026-01-08'),
(3, 3, 800, '2026-01-10'),
(4, 1, 1500, '2026-01-15'),
(5, 2, 2500, '2026-01-20'),
(1, 3, 800, '2026-02-03'),
(2, 1, 1500, '2026-02-07'),
(3, 2, 2500, '2026-02-12'),
(4, 3, 800, '2026-02-18'),
(5, 1, 1500, '2026-02-25');

-- Update course fee
UPDATE courses
SET monthly_fee = 1800
WHERE course_id = 1;

-- Delete one payment
DELETE FROM payments
WHERE payment_id = 10;

-- Display payment details using JOIN
SELECT
    students.name,
    courses.course_name,
    payments.amount,
    payments.paid_on
FROM payments
INNER JOIN students
ON payments.student_id = students.student_id
INNER JOIN courses
ON payments.course_id = courses.course_id
ORDER BY payments.paid_on;
