-- INNER JOIN: show each employee and that department's manager
SELECT b.emp_name, b.emp_dept, d.manager_name
FROM bridgeon AS b
INNER JOIN departments AS d
    ON b.emp_dept = d.emp_dept;

-- LEFT JOIN: keeps every employee even if the department has no manager
SELECT b.emp_name, b.emp_dept, d.manager_name
FROM bridgeon AS b
LEFT JOIN departments AS d
    ON b.emp_dept = d.emp_dept;

-- COALESCE: replace a NULL manager name with text
SELECT b.emp_name,
       b.emp_dept,
       COALESCE(d.manager_name, 'Manager not assigned') AS manager_name
FROM bridgeon AS b
LEFT JOIN departments AS d
    ON b.emp_dept = d.emp_dept;

-- CASE: give every salary a label
SELECT emp_name,
       emp_salary,
       CASE
           WHEN emp_salary >= 90000 THEN 'High'
           WHEN emp_salary >= 75000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_level
FROM bridgeon
ORDER BY emp_salary DESC;
