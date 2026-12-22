CREATE DATABASE IF NOT EXISTS function_practice;
USE function_practice;

CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    gender VARCHAR(10),
    score DECIMAL(4,2)
);

INSERT INTO students (student_id, full_name, birth_year, gender, score)
VALUES
('SV001', 'Nguyễn Văn An', 2004, 'Nam', 7.85),
('SV002', 'Trần Thị Bình', 2005, 'Nữ', 8.42),
('SV003', 'Lê Hoàng Cường', 2003, 'Nam', 6.37),
('SV004', 'Phạm Thu Dung', 2005, 'Nữ', 9.16),
('SV005', 'Hoàng Minh Đức', 2004, 'Nam', 5.74);

SELECT student_id, UPPER(full_name) AS full_name
FROM students;

SELECT full_name, YEAR(CURDATE()) - birth_year AS age
FROM students;

SELECT full_name, ROUND(score, 1) AS score
FROM students;

SELECT COUNT(*) AS total_students,
       MAX(score) AS max_score,
       MIN(score) AS min_score
FROM students;