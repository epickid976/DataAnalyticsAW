-- Use your database
USE sample;
GO

-- Drop old tables if they exist (so you can rerun safely)
IF OBJECT_ID('works_on', 'U') IS NOT NULL DROP TABLE works_on;
IF OBJECT_ID('project',  'U') IS NOT NULL DROP TABLE project;
IF OBJECT_ID('employee', 'U') IS NOT NULL DROP TABLE employee;
IF OBJECT_ID('department','U') IS NOT NULL DROP TABLE department;
GO

-- ==============================
-- Department
-- ==============================
CREATE TABLE department (
                            dept_id     INT IDENTITY(1,1) PRIMARY KEY,
                            dept_name   VARCHAR(100) NOT NULL UNIQUE
);
GO

-- ==============================
-- Employee
-- ==============================
CREATE TABLE employee (
                          emp_id      INT IDENTITY(1,1) PRIMARY KEY,
                          first_name  VARCHAR(50) NOT NULL,
                          last_name   VARCHAR(50) NOT NULL,
                          sex         CHAR(1)     NULL,
                          salary      DECIMAL(10,2) NULL,
                          dept_id     INT NULL,
                          FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
GO

-- ==============================
-- Project
-- ==============================
CREATE TABLE project (
                         proj_id     INT IDENTITY(1,1) PRIMARY KEY,
                         proj_name   VARCHAR(100) NOT NULL,
                         dept_id     INT NOT NULL,
                         FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
GO

-- ==============================
-- Works_On (many-to-many relationship)
-- ==============================
CREATE TABLE works_on (
                          emp_id      INT NOT NULL,
                          proj_id     INT NOT NULL,
                          hours       DECIMAL(4,1) NULL,
                          PRIMARY KEY (emp_id, proj_id),
                          FOREIGN KEY (emp_id) REFERENCES employee(emp_id),
                          FOREIGN KEY (proj_id) REFERENCES project(proj_id)
);
GO