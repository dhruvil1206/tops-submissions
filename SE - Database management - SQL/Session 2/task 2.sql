
CREATE DATABASE IF NOT EXISTS school_db;

USE school_db;

CREATE TABLE IF NOT EXISTS students (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    class VARCHAR(10),
    city VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(40) NOT NULL,
    max_marks INT
);

CREATE TABLE IF NOT EXISTS marks (
    marks_id INT PRIMARY KEY AUTO_INCREMENT,
    roll_no INT,
    subject_id INT,
    marks_obtained INT
);

DESCRIBE students;

DESCRIBE subjects;

DESCRIBE marks;
