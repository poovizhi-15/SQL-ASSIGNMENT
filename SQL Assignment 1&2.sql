CREATE DATABASE Employee;
USE employee;
CREATE TABLE Departments(
department_id INT,
department_name VARCHAR(100) 
);
CREATE TABLE Location(
location_id INT,
location VARCHAR(30)
);
CREATE TABLE employees(
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50) NOT NULL,
gender ENUM('M','F'),
age INT CHECK(age>=18),
hire_date DATE DEFAULT (CURRENT_TIMESTAMP)
designation VARCHAR(100),
department_id INT,
location_id INT,
salary DECIMAL(10,2)
);
ALTER TABLE employees
ADD email VARCHAR(100);
ALTER TABLE employees
MODIFY designation VARCHAR(200);
ALTER TABLE employees
DROP age;
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE departments TO departments_Info;
RENAME TABLE Location TO Locations;
TRUNCATE TABLE employees;
DROP TABLE Employees;
DROP DATABASE employee;
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT(current_date),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    CONSTRAINT fk_location
        FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);
 INSERT INTO departments(department_id,department_name)VALUES
(1,'Finance'),
(2,'Human Resources'),
(3,'IT'),
(4,'Marketing');
INSERT INTO Location(location)VALUES
('Chennai'),
('Bangalore'),
('Coimbatore'),
('Pune');
INSERT INTO Employees
(employee_id,employee_name,gender,age,hire_date,designation,department_id,location_id,salary)
VALUES
(101,'Raghul','M',30,'2016-07-15','HR Executive',1,1,60000.00),
(102,'Arun Kumar','M',33,'2012-05-25','Analyst',2,2,35000.00),
(103,'Poovizhi','F',35,'2010-01-20','Software Engineer',3,3,70000.00),
(104,'Dhivya','F',36,'2006-04-09','Marketing Associate',4,1,30000.00),
(105,'Ravi','M',38,'2018-02-04','Project Manager',3,2,85000.00)
(106,'Sudha','F',31,'2017-06-08','Aanalyst',1,3,55000.00);

Select * From Employees;
Select * from Location;
select * from Departments;

SELECT DISTINCT salary FROM employees;

SELECT age AS Employee_Age,
  salary AS Employee_Salary
FROM employees;

SELECT * FROM employees
WHERE salary > 50000
  AND hire_date < '2016-01-01';
  
  UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

SELECT * FROM employees
ORDER BY department_id ASC, salary DESC;

SELECT * FROM employees
WHERE YEAR(hire_date) = 2018
ORDER BY hire_date
LIMIT 5;

SELECT SUM(e.salary) AS Total_Finance_Salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

SELECT designation, AVG(salary) AS Avg_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

SELECT location_id, AVG(age) AS Avg_Age
FROM employees
WHERE gender = 'Female'
GROUP BY location_id
HAVING AVG(age) < 30;

SELECT 
  e.employee_name,
  e.designation,
  d.department_name
  FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

SELECT 
  d.department_name,
  COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

SELECT 
  l.location_name,
  e.employee_name
FROM employees e
RIGHT JOIN locations l
ON e.location_id = l.location_id;











