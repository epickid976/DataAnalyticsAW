/* Use your database */
USE sample;
GO

/*-----------------------------------------------------------
  1) Clean slate (drop in FK order)
-----------------------------------------------------------*/
IF OBJECT_ID('dbo.works_on', 'U') IS NOT NULL DROP TABLE dbo.works_on;
IF OBJECT_ID('dbo.employee', 'U') IS NOT NULL DROP TABLE dbo.employee;
IF OBJECT_ID('dbo.project',  'U') IS NOT NULL DROP TABLE dbo.project;
IF OBJECT_ID('dbo.department','U') IS NOT NULL DROP TABLE dbo.department;
GO

/*-----------------------------------------------------------
  2) Tables (schemas match screenshots)
-----------------------------------------------------------*/

-- department
CREATE TABLE dbo.department (
                                dept_no   VARCHAR(10)  NOT NULL PRIMARY KEY,   -- d1, d2, d3
                                dept_name VARCHAR(100) NOT NULL,
                                location  VARCHAR(100) NOT NULL
);
GO

-- employee
CREATE TABLE dbo.employee (
                              emp_no     INT          NOT NULL PRIMARY KEY,  -- e.g., 25348, 10102, 9031
                              emp_fname  VARCHAR(50)  NOT NULL,
                              emp_lname  VARCHAR(50)  NOT NULL,
                              dept_no    VARCHAR(10)  NOT NULL,
                              CONSTRAINT FK_employee_department
                                  FOREIGN KEY (dept_no) REFERENCES dbo.department(dept_no)
);
GO

-- project
CREATE TABLE dbo.project (
                             project_no  VARCHAR(10)  NOT NULL PRIMARY KEY, -- p1, p2, p3
                             project_nar VARCHAR(100) NOT NULL,             -- matches label in screenshot
                             budget      INT          NOT NULL
);
GO

-- works_on (allow multiple assignments per emp/project over time)
CREATE TABLE dbo.works_on (
                              emp_no     INT          NOT NULL,
                              project_no VARCHAR(10)  NOT NULL,
                              job        VARCHAR(50)  NULL,
                              enter_date DATE         NOT NULL,
                              CONSTRAINT PK_works_on PRIMARY KEY (emp_no, project_no, enter_date),
                              CONSTRAINT FK_works_on_employee FOREIGN KEY (emp_no) REFERENCES dbo.employee(emp_no),
                              CONSTRAINT FK_works_on_project  FOREIGN KEY (project_no) REFERENCES dbo.project(project_no)
);
GO

/*-----------------------------------------------------------
  3) Seed data (exactly as shown)
-----------------------------------------------------------*/

-- department
INSERT INTO dbo.department (dept_no, dept_name, location) VALUES
                                                              ('d1', 'Research',   'Dallas'),
                                                              ('d2', 'Accounting', 'Seattle'),
                                                              ('d3', 'Marketing',  'Dallas');

-- employee
INSERT INTO dbo.employee (emp_no, emp_fname, emp_lname, dept_no) VALUES
                                                                     (25348, 'Matthew', 'Smith',    'd3'),
                                                                     (10102, 'Ann',     'Jones',    'd3'),
                                                                     (18316, 'John',    'Barrimore','d1'),
                                                                     (29346, 'James',   'James',    'd2'),
                                                                     ( 9031, 'Elke',    'Hansel',   'd2'),
                                                                     ( 2581, 'Elsa',    'Bertoni',  'd2'),
                                                                     (28559, 'Sybill',  'Moser',    'd1');

-- project
INSERT INTO dbo.project (project_no, project_nar, budget) VALUES
                                                              ('p1', 'Apollo',  120000),
                                                              ('p2', 'Gemini',   95000),
                                                              ('p3', 'Mercury', 186500);

-- works_on
INSERT INTO dbo.works_on (emp_no, project_no, job,    enter_date) VALUES
                                                                      (10102, 'p1', 'Analyst', '2006-10-01'),
                                                                      (10102, 'p3', 'Manager', '2008-01-01'),
                                                                      (25348, 'p2', 'Clerk',   '2007-02-15'),
                                                                      (18316, 'p2', NULL,      '2007-06-01'),   -- job omitted in your image
                                                                      (29346, 'p2', NULL,      '2006-12-15'),
                                                                      ( 2581, 'p3', 'Analyst', '2007-10-15'),
                                                                      ( 9031, 'p1', 'Manager', '2007-04-15'),
                                                                      (28559, 'p1', NULL,      '2007-08-01'),
                                                                      (28559, 'p2', 'Clerk',   '2008-02-01'),
                                                                      ( 9031, 'p3', 'Clerk',   '2006-11-15'),
                                                                      (29346, 'p1', 'Clerk',   '2007-01-04');
GO