/* SQL Assignment - 1 */ 

-- Create Database
CREATE DATABASE IF NOT EXISTS employee_details;
USE employee_details;

-- Departments Table
CREATE TABLE Departments
	(
    department_id INT  PRIMARY KEY,
    department_name VARCHAR(100)
    );

-- Location Table
CREATE TABLE location
	(
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100)
    );

-- Employees Table
CREATE TABLE Employees
	(
    employee_id  INT PRIMARY KEY,
    employee_name VARCHAR(100),
    gender ENUM("M","F"),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    

    FOREIGN KEY(department_id)
    REFERENCES Departments(department_id),
    
	FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
	);

-- ALTER TABLE Add Email Column
ALTER TABLE Employees
ADD email VARCHAR(150);

-- Modify Designation Column
ALTER TABLE Employees
MODIFY designation VARCHAR(200);

-- Drop Age Column
ALTER TABLE Employees
DROP COLUMN age;

-- Rename hire_date to date_of_joining
ALTER TABLE Employees
RENAME COLUMN  hire_date TO date_of_joining;

-- Rename the "Location" table to "Locations". 
RENAME TABLE Location TO Locations;

-- Rename Tables
RENAME TABLE Departments TO Departments_Info;

-- Truncate Employees Table
TRUNCATE TABLE Employees;
    
-- Drop Employees Table
DROP TABLE Employees;

-- Drop Database
DROP DATABASE employee_details;

-- Database Recreation
-- Create Database
CREATE DATABASE IF NOT EXISTS employee;
USE employee;
 
-- Departments Table with Constraints
CREATE TABLE Departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- Locations Table with Constraints
CREATE TABLE Location
(
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);
    
-- Employees Table with Constraints    
CREATE TABLE Employees
(
	employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender ENUM("M","F") CHECK (gender IN ("M","F")),
    age INT CHECK (age >=18),
    hire_date DATE  DEFAULT (CURRENT_DATE()),
    designation VARCHAR(200),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);

/*ALTER TABLE Employees 
ADD CONSTRAINT fk_employees_department 
FOREIGN KEY (department_id) 
REFERENCES Departments(department_id);*/

/*ALTER TABLE Employees
ADD CONSTRAINT fk__employees_location
FOREIGN KEY (location_id)
REFERENCES Locations(location_id);*/

desc employees;
DESC Locations; 

/* SQL Assignment - 2 */ 


USE employees;

INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO location (location_id, location_name) VALUES
(1,'Chennai'),
(2, 'Bangalore'),
(3, 'Hyderabad'),
(4, 'Pune');


INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);


SELECT * FROM employees;
-- TASK
-- Clause & Operators

-- 1. DISTINCT VALUES
/* Retrieve all unique salaries from the employees table:*/

Select distinct salary
from employees;

-- 2. ALIAS (AS)
/* Display age as Employee_Age and salary as Employee_Salary:*/

SELECT 
age AS Employee_Age,
Salary AS Employee_Salary
FROM employees;

-- 3. WHERE Clause & Operators
/* Retrieve employees with a salary greater than ₹50,000 and hired before January 1, 2016: */

SELECT *
FROM employees
WHERE salary > 50000
AND hire_date < '2016-01-01';

/* Find the employee whose designation is missing and fill it with "Data Scientist". */

SELECT *
FROM employees
WHERE designation IS NULL;

/* Update the missing designation to Data Scientist: */

UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

/* To verify the update:*/

SELECT employee_id, employee_name, designation
FROM employees
WHERE designation = 'Data Scientist';

-- Sorting and Grouping Data
-- 1. ORDER BY
/* Sort employees by:
•	department_id → ascending order 
•	salary → descending order */

SELECT * FROM employees
ORDER BY department_id ASC, salary DESC;

-- 2. LIMIT
-- Display the first five employees hired during 2018:

SELECT * FROM employees
WHERE hire_date>='2018-01-01'
AND hire_date<'2019-01-01'
ORDER BY hire_date ASC
LIMIT 5;

-- 3. Aggregate Functions
-- Calculate the total salary of employees in the Finance department:

SELECT 
    SUM(e.salary) AS Total_Finance_Salary
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

-- Find the minimum age among all employees:

SELECT 
MIN(age) AS Minimum_Age
FROM employees;

-- 4. GROUP BY
-- Find the maximum salary for each location:
SELECT l.location,
	MAX(e.salary) AS Maximum_Salary
FROM employees AS e
INNER JOIN location AS l
    ON e.location_id = l.location_id
GROUP BY l.location;

-- Calculate the average salary for each designation containing the word Analyst:

SELECT designation,
AVG(salary) AS Average_Salary
FROM employees
Where designation LIKE '%Analyst%'
GROUP BY designation;

-- 5. HAVING
-- Find departments with fewer than three employees:
SELECT 
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS Employee_Count
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY 
    d.department_id,
    d.department_name
HAVING COUNT(e.employee_id) < 3;

-- Find locations where female employees have an average age below 30:

SELECT 
    l.location_name,
    AVG(e.age) AS Average_Female_Age
FROM employees AS e
LEFT JOIN location AS l
    ON e.location_id = l.location_id
WHERE e.gender = 'F'
GROUP BY 
    l.location_id,
    l.location_name
HAVING AVG(e.age) < 30;
DESCRIBE location;
-- Joins

/* 1. INNER JOIN
Display employee names, designations, and department names:*/

SELECT 
    e.employee_name,
    e.designation,
    d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;

-- LEFT JOIN
/* List all departments and the total number of employees, 
including departments with no employees:*/

SELECT 
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 3. RIGHT JOIN
/* Display all locations and the employees assigned to them:*/ 

SELECT 
    l.location_name,
    e.employee_name
FROM employees AS e
RIGHT JOIN location AS l
    ON e.location_id = l.location_id;
    
-- 4. CROSS JOIN
/* Show all possible department and location combinations:*/

SELECT 
    d.department_name,
    l.location_name
FROM departments AS d
CROSS JOIN location AS l;

-- 5. SELF JOIN
/* Show pairs of employees working in the same department, excluding self-pairs:*/

SELECT 
    e1.employee_name AS Employee_1,
    e2.employee_name AS Employee_2,
    e1.department_id
FROM employees AS e1
INNER JOIN employees AS e2
    ON e1.department_id = e2.department_id
   AND e1.employee_id < e2.employee_id;
 
 -- WINDOW FUNCTIONS  
/* 1. Rank employees by salary using RANK()*/
SELECT 
    employee_id,
    employee_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS Salary_Rank
FROM employees;

/* 2. Rank employees by salary within each department using DENSE_RANK()*/
SELECT 
    employee_id,
    employee_name,
    department_id,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS Department_Salary_Rank
FROM employees;

-- 3. Running total salary by department
SELECT 
    employee_id,
    employee_name,
    department_id,
    salary,
    SUM(salary) OVER (
        PARTITION BY department_id
        ORDER BY employee_id
    ) AS Running_Total_Salary
FROM employees;
