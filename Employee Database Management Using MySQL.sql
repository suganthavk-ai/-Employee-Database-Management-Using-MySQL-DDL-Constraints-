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
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,
    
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
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,
    
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);

ALTER TABLE Employees
ADD CONSTRAINT fk_department
FOREIGN KEY (department_id)
REFERENCES Departments(department_id);

ALTER TABLE Employees
ADD CONSTRAINT fk_location
FOREIGN KEY (location_id)
REFERENCES Locations(location_id);

desc employees;
