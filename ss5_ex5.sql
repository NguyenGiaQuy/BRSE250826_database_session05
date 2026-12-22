CREATE DATABASE IF NOT EXISTS score_statistics;
USE score_statistics;

CREATE TABLE scores (
    student_id VARCHAR(10),
    subject VARCHAR(50),
    score DECIMAL(4,2),
    PRIMARY KEY (student_id, subject)
);

INSERT INTO scores (student_id, subject, score)
VALUES
('SV001', 'Toán', 8.0),
('SV001', 'Lý', 7.5),
('SV001', 'Hóa', 9.0),
('SV002', 'Toán', 6.0),
('SV002', 'Lý', 5.5),
('SV002', 'Hóa', 7.0),
('SV003', 'Toán', 9.5),
('SV003', 'Lý', 9.0),
('SV003', 'Hóa', 8.5),
('SV004', 'Toán', 7.0),
('SV004', 'Lý', 6.5),
('SV004', 'Hóa', 7.5),
('SV005', 'Toán', 4.5),
('SV005', 'Lý', 6.0),
('SV005', 'Hóa', 5.0);

SELECT student_id, AVG(score) AS avg_score
FROM scores
GROUP BY student_id;

SELECT student_id, AVG(score) AS avg_score
FROM scores
GROUP BY student_id
HAVING AVG(score) >= 7.0;

SELECT student_id, AVG(score) AS avg_score
FROM scores
GROUP BY student_id
HAVING AVG(score) = (
    SELECT MAX(avg_score)
    FROM (
        SELECT AVG(score) AS avg_score
        FROM scores
        GROUP BY student_id
    ) AS t
);

SELECT student_id, AVG(score) AS avg_score
FROM scores
GROUP BY student_id
HAVING AVG(score) > (SELECT AVG(score) FROM scores);