-- Add foreign key for students
ALTER TABLE marks
ADD CONSTRAINT fk_marks_student
FOREIGN KEY (roll_no)
REFERENCES students(roll_no);

-- Add foreign key for subjects
ALTER TABLE marks
ADD CONSTRAINT fk_marks_subject
FOREIGN KEY (subject_id)
REFERENCES subjects(subject_id);

-- Test foreign key
INSERT INTO marks (roll_no, subject_id, marks)
VALUES (99, 1, 75);

-- Expected error:
-- Cannot add or update a child row:
-- a foreign key constraint fails