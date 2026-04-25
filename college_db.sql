-- College Database Setup
-- MySQL 9.7.0

CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

-- Students table
CREATE TABLE IF NOT EXISTS students (
  student_id INT PRIMARY KEY,
  name VARCHAR(50)
);

-- Marks table
CREATE TABLE IF NOT EXISTS marks (
  mark_id INT PRIMARY KEY,
  student_id INT,
  subject VARCHAR(50),
  marks INT,
  FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Insert students
INSERT IGNORE INTO students VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Keerthi');

-- Insert marks
INSERT IGNORE INTO marks VALUES
(101, 1, 'Maths', 80),
(102, 2, 'Science', 90),
(103, 1, 'English', 85);

-- Query: Join students with their marks
SELECT students.name, marks.subject, marks.marks
FROM students
INNER JOIN marks
ON students.student_id = marks.student_id;
