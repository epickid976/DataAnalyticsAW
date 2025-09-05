DROP TABLE IF EXISTS dbo.works_on;
DROP TABLE IF EXISTS dbo.project;
GO

CREATE TABLE dbo.project (
 project_no   VARCHAR(10)  NOT NULL PRIMARY KEY,
 project_name VARCHAR(100) NOT NULL,
 budget       INT          NOT NULL
);
GO

-- Recreate works_on since it depends on project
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