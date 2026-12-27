-- TABLE: students
CREATE DATABASE college_data;
USE college_data;

CREATE TABLE students(
    student_id INT(2),
    name CHAR(30),
    phone BIGINT(90),
    city VARCHAR(100),
    marks DECIMAL(5,3)
);

INSERT INTO students(student_id,name,phone,city,marks)
VALUES
(101,'ARAV PATIL',9823456781,'Punr',88.56),
(102,'Sneha Joshi',9765432109,'Nashik',92.1),
(103,'Rohan Valve',9890123456,'Mumbai',79),
(104,'Priya Nair',9123456780,'Nagpur',75.80),
(105,'Samarth Deore',9543210987,'Nashik',69.50);

SELECT AVG(marks) FROM students;

-- TABLE 1: employee
CREATE DATABASE employee;
USE employee;

CREATE TABLE employee(
    empolye_id TINYINT(4),
    name CHAR(50),
    dept_id INT(20)
);

INSERT INTO employee(empolye_id,name,dept_id)
VALUES
(101,'Aarav Sharma',10),
(102,'Sneha Patil',20),
(103,'Rohan Deshmukh',10),
(104,'Priya Nair',30),
(105,'Vikram Joshi',20),
(106,'Neha Kulkarni',40);

-- TABLE 2: department
CREATE TABLE department(
    dept_id INT(40),
    department VARCHAR(70)
);

INSERT INTO department(dept_id,department)
VALUES
(10,'Engineering'),
(20,'Marketing'),
(30,'Finance'),
(50,'Human Resources');

SELECT * FROM employee;
SELECT * FROM department;

-- INNER JOIN
SELECT department.department, employee.empolye_id, name
FROM department
INNER JOIN employee
ON department.dept_id = employee.dept_id;

-- RIGHT JOIN
SELECT department.department, employee.empolye_id, name
FROM department
RIGHT JOIN employee
ON department.dept_id = employee.dept_id;

-- LEFT JOIN
SELECT department.department, employee.empolye_id, name
FROM department
LEFT JOIN employee
ON department.dept_id = employee.dept_id;