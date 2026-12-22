CREATE DATABASE IF NOT EXISTS groupby_practice;
USE groupby_practice;

CREATE TABLE employees (
    emp_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(12,2)
);

INSERT INTO employees (emp_id, full_name, department, salary)
VALUES
('NV01', 'Nguyễn Văn An', 'IT', 15000000),
('NV02', 'Trần Thị Bình', 'IT', 18000000),
('NV03', 'Lê Hoàng Cường', 'IT', 12000000),
('NV04', 'Phạm Thu Dung', 'IT', 20000000),
('NV05', 'Hoàng Minh Đức', 'HR', 9000000),
('NV06', 'Vũ Thị Hà', 'HR', 11000000),
('NV07', 'Đặng Quốc Khánh', 'Sales', 10000000),
('NV08', 'Bùi Thu Lan', 'Sales', 8000000),
('NV09', 'Đỗ Minh Long', 'Sales', 12000000),
('NV10', 'Ngô Thị Mai', 'Sales', 9500000),
('NV11', 'Phan Văn Nam', 'Marketing', 14000000),
('NV12', 'Lý Thị Oanh', 'Marketing', 13000000);

SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(*) > 3;

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 12000000;