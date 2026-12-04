-- Basic SELECT and filtering
SELECT * FROM bridgeon;

SELECT emp_name, emp_salary
FROM bridgeon;

SELECT *
FROM bridgeon
WHERE emp_dept = 'python';

SELECT *
FROM bridgeon
WHERE emp_salary > 80000;

-- Sorting and limiting
SELECT *
FROM bridgeon
ORDER BY emp_salary DESC;

SELECT *
FROM bridgeon
ORDER BY emp_salary DESC
LIMIT 1;

SELECT *
FROM bridgeon
ORDER BY emp_salary DESC
LIMIT 1 OFFSET 1;

-- Aggregate functions
SELECT COUNT(em_id) AS employee_count
FROM bridgeon;

SELECT SUM(emp_salary) AS total_salary
FROM bridgeon;

SELECT AVG(emp_salary) AS average_salary
FROM bridgeon;

-- Subquery: employees paid above the company average
SELECT emp_name, emp_salary
FROM bridgeon
WHERE emp_salary > (
    SELECT AVG(emp_salary)
    FROM bridgeon
);

-- GROUP BY
SELECT emp_dept, COUNT(em_id) AS employee_count
FROM bridgeon
GROUP BY emp_dept;

SELECT emp_dept, MAX(emp_salary) AS highest_salary
FROM bridgeon
GROUP BY emp_dept;

SELECT emp_dept, MIN(emp_salary) AS lowest_salary
FROM bridgeon
GROUP BY emp_dept;

SELECT emp_dept, AVG(emp_salary) AS average_salary
FROM bridgeon
GROUP BY emp_dept;

-- HAVING filters groups after GROUP BY
SELECT emp_dept, COUNT(em_id) AS employee_count
FROM bridgeon
GROUP BY emp_dept
HAVING COUNT(em_id) > 2;

SELECT emp_dept, SUM(emp_salary) AS total_salary
FROM bridgeon
GROUP BY emp_dept
HAVING SUM(emp_salary) > 250000
ORDER BY total_salary DESC;
