CREATE TABLE Departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location TEXT
);

CREATE TABLE Employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    gender TEXT,
    position TEXT,
    birth_year INTEGER,
    salary REAL,
    department_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    department_id INTEGER,
    budget REAL,
    status TEXT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

--Preview First Few Rows

SELECT * FROM Departments LIMIT 5;
SELECT * FROM Employees LIMIT 5;
SELECT * FROM Projects LIMIT 5;

--2. Count Missing Values Per Column
--Departments Table

SELECT
  SUM(department_id IS NULL) AS miss_department_id,
  SUM(department_name IS NULL) AS miss_department_name,
  SUM(location IS NULL) AS miss_location
FROM Departments;

--Employees Table

SELECT
  SUM(employee_id IS NULL) AS miss_employee_id,
  SUM(name IS NULL) AS miss_name,
  SUM(gender IS NULL) AS miss_gender,
  SUM(position IS NULL) AS miss_position,
  SUM(birth_year IS NULL) AS miss_birth_year,
  SUM(salary IS NULL) AS miss_salary,
  SUM(department_id IS NULL) AS miss_department_id
FROM Employees;

--Projects Table

SELECT
  SUM(project_id IS NULL) AS miss_project_id,
  SUM(project_name IS NULL) AS miss_project_name,
  SUM(department_id IS NULL) AS miss_department_id,
  SUM(budget IS NULL) AS miss_budget,
  SUM(status IS NULL) AS miss_status
FROM Projects;


--3. Replace NULLs with Defaults ("unknown" or 0 as appropriate)
--Employees Table

UPDATE Employees
SET
  gender = COALESCE(gender, 'unknown'),
  position = COALESCE(position, 'unknown'),
  birth_year = COALESCE(birth_year, 0),
  salary = COALESCE(salary, 0);

  --Departments Table

UPDATE Departments
SET
  department_name = COALESCE(department_name, 'unknown'),
  location = COALESCE(location, 'unknown');

  --Projects Table

UPDATE Projects
SET
  project_name = COALESCE(project_name, 'unknown'),
  budget = COALESCE(budget, 0),
  status = COALESCE(status, 'unknown');

  
  --4. Check That NULLs Are Replaced
--Employees Table

SELECT * FROM Employees
WHERE gender IS NULL OR position IS NULL OR birth_year IS NULL OR salary IS NULL;

--Departments Table

SELECT * FROM Departments
WHERE department_name IS NULL OR location IS NULL;

--Projects Table

SELECT * FROM Projects
WHERE project_name IS NULL OR budget IS NULL OR status IS NULL;

--5. Useful Data Understanding & Aggregation Queries
--a. Average Salary Per Department

SELECT Departments.department_name, AVG(Employees.salary) AS avg_salary, COUNT(Employees.employee_id) AS num_employees
FROM Employees
JOIN Departments ON Employees.department_id = Departments.department_id
GROUP BY Departments.department_id
ORDER BY avg_salary DESC
LIMIT 5;

--b. Position Distribution Among Employees

SELECT position, COUNT(*) AS count
FROM Employees
GROUP BY position
ORDER BY count DESC;

--c. Top Departments by Number of Projects

SELECT Departments.department_name, COUNT(Projects.project_id) AS num_projects
FROM Projects
JOIN Departments ON Projects.department_id = Departments.department_id
GROUP BY Departments.department_id
ORDER BY num_projects DESC;

--d. Project Status Distribution

SELECT status, COUNT(*) AS count
FROM Projects
GROUP BY status
ORDER BY count DESC;

--e. Departments with the Highest Average Project Budget

SELECT Departments.department_name, AVG(Projects.budget) AS avg_budget
FROM Projects
JOIN Departments ON Projects.department_id = Departments.department_id
GROUP BY Departments.department_id
ORDER BY avg_budget DESC
LIMIT 5;
