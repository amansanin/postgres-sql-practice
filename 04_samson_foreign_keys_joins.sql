-- Practice database: samson

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(10)
);

INSERT INTO departments (dept_id, dept_name) VALUES
    (101, 'python'),
    (102, 'Java'),
    (103, 'Dotnet'),
    (104, 'C++');

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(10),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO employees (emp_id, emp_name, dept_id) VALUES
    (1, 'ajmal', 101),
    (2, 'ameen', 102),
    (3, 'jaseem', 103);

-- INNER JOIN: matching employee and department rows
SELECT employees.emp_id, employees.emp_name, departments.dept_name
FROM departments
JOIN employees
    ON departments.dept_id = employees.dept_id;

-- LEFT JOIN: includes department 104 even though it has no employee
SELECT departments.dept_id,
       departments.dept_name,
       employees.emp_name
FROM departments
LEFT JOIN employees
    ON departments.dept_id = employees.dept_id;

-- COALESCE: replace a missing employee name
SELECT departments.dept_name,
       COALESCE(employees.emp_name, 'No employee') AS employee_name
FROM departments
LEFT JOIN employees
    ON departments.dept_id = employees.dept_id;

-- CASE: label department IDs
SELECT employees.emp_id,
       departments.dept_name,
       CASE
           WHEN departments.dept_id = 101 THEN 'python'
           WHEN departments.dept_id = 102 THEN 'java'
           WHEN departments.dept_id = 103 THEN 'dotnet'
           WHEN departments.dept_id = 104 THEN 'c++'
       END AS department_label
FROM departments
JOIN employees
    ON departments.dept_id = employees.dept_id;
