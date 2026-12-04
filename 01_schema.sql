-- PostgreSQL Employee Practice: schema and sample data

CREATE TABLE departments (
    emp_dept VARCHAR(50) PRIMARY KEY,
    manager_name VARCHAR(50)
);

CREATE TABLE bridgeon (
    em_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    emp_dept VARCHAR(50) NOT NULL,
    emp_salary INT NOT NULL CHECK (emp_salary > 0),
    CONSTRAINT fk_bridgeon_department
        FOREIGN KEY (emp_dept)
        REFERENCES departments(emp_dept)
);

INSERT INTO departments (emp_dept, manager_name) VALUES
    ('python', 'Ravi'),
    ('java', 'Anil'),
    ('c++', 'Meena'),
    ('dotnet', 'Suresh'),
    ('data_science', 'Nisha'),
    ('jws', NULL);

INSERT INTO bridgeon (em_id, emp_name, emp_dept, emp_salary) VALUES
    (1, 'danish', 'data_science', 67999),
    (2, 'ajmal', 'python', 85999),
    (3, 'niyas', 'java', 89000),
    (4, 'shafeek', 'python', 65800),
    (5, 'ameen', 'c++', 78654),
    (6, 'irfan', 'dotnet', 96000),
    (7, 'aman', 'data_science', 98666),
    (8, 'faheema', 'jws', 81799),
    (9, 'andros', 'dotnet', 78654),
    (10, 'cr7', 'c++', 75999),
    (11, 'faheem', 'java', 87999),
    (12, 'sara', 'python', 92000),
    (13, 'rahul', 'java', 83000),
    (14, 'meera', 'dotnet', 88000),
    (15, 'arun', 'c++', 71000),
    (16, 'fathima', 'data_science', 95000);
