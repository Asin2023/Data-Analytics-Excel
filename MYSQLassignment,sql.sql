CREATE DATABASE employee;
USE employee;
USE employee;

CREATE TABLE Departments (
    department_id INT,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT,
    location VARCHAR(100)
);

SHOW TABLES;

SHOW TABLES;

CREATE TABLE Employees (
    employee_id INT,
    employee_name VARCHAR(100),
    gender CHAR(1),
    age INT,
    hire_date DATE,
    designation VARCHAR(50),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2)
);

SHOW TABLES;

SHOW TABLES;

ALTER TABLE Employees
ADD email VARCHAR(100);

ALTER TABLE Employees
MODIFY designation VARCHAR(100);

ALTER TABLE Employees
MODIFY designation VARCHAR(100);

ALTER TABLE Employees
DROP COLUMN age;

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

DESCRIBE Employees;

DESCRIBE Employees;

RENAME TABLE Departments TO Departments_Info;

RENAME TABLE Location TO Locations;

RENAME TABLE Location TO Locations;

SHOW TABLES;

SHOW TABLES;

RENAME TABLE Location TO Locations;

CREATE TABLE Locations (
    location_id INT,
    location VARCHAR(100)
);

CREATE TABLE Locations (
    location_id INT,
    location VARCHAR(100)
);

SHOW TABLES;

SHOW TABLES;

TRUNCATE TABLE Employees;

DESCRIBE Employees;

DROP TABLE Employees;

DROP DATABASE employee;

DROP DATABASE employee;

CREATE DATABASE employee;

CREATE DATABASE employee;

USE employee;

USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);


DESCRIBE Departments;

DESCRIBE Departments;

CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);

DESCRIBE Location;

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);

DESCRIBE Employees;

SHOW TABLES;

DESCRIBE Departments;

DESCRIBE Location;

DESCRIBE Employees;

INSERT INTO Departments
(department_id, department_name)
VALUES
(1, 'HR'),
(2, 'Finance');

SELECT * FROM Departments;

INSERT INTO Location (location)
VALUES
('Kochi'),
('Kozhikode'),
('Trivandrum');

INSERT INTO Location (location)
VALUES
('Kochi'),
('Kozhikode'),
('Trivandrum');

SELECT * FROM Location;


SELECT * FROM Location;

SHOW CREATE TABLE Location;

INSERT INTO Employees
(employee_id, employee_name, gender, age, designation,
 department_id, location_id, salary)
VALUES
(101, 'Arun', 'M', 25, 'Manager', 1, 1, 35000.00),
(102, 'Priya', 'F', 28, 'Accountant', 2, 2, 30000.00),
(103, 'Rahul', 'M', 32, 'Developer', 1, 3, 45000.00);

SELECT * FROM Employees;

SELECT
    employee_name,
    department_id,
    location_id
FROM Employees;

SELECT employee_id, employee_name, hire_date
FROM Employees;

INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id)
VALUES
(104, 'Test User', 'M', 17, 1, 1);

INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id)
VALUES
(104, 'Test User', 'M', 17, 1, 1);

INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id)
VALUES
(105, 'Test User', 'X', 25, 1, 1);

INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id)
VALUES
(105, 'Test User', 'X', 25, 1, 1);

INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id)
VALUES
(106, NULL, 'M', 25, 1, 1);

INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id)
VALUES
(107, 'Test User', 'M', 25, 999, 1);

INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id)
VALUES
(108, 'Test User', 'M', 25, 1, 999);

SHOW CREATE TABLE Employees;

SHOW TABLES;

