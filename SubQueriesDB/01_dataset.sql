/* =====================================================================
   SUBQUERIES LECTURE - DATASET
   Database : SQL Server
   Tables   : departments (4 rows), employees (8 rows)

     departments (dept_id, dept_name, city)
     employees   (emp_id, name, dept_id, salary, manager_id)

     departments --< employees            (dept_id)
     employees.manager_id -> employees.emp_id

   Notes:
     - Simran ka dept_id NULL hai, isliye lecture mein kai jagah
       WHERE dept_id IS NOT NULL lagaya hai.
     - Finance department mein koi employee nahi hai.
   ===================================================================== */

-- Step 1: Database banao (agar pehle se hai to CREATE wali line skip kar do)
CREATE DATABASE SubQueriesDB;
GO
USE SubQueriesDB;
GO

-- Step 2: Tables banao
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  dept_id   INT PRIMARY KEY,
  dept_name VARCHAR(20),
  city      VARCHAR(20)
);

CREATE TABLE employees (
  emp_id     INT PRIMARY KEY,
  name       VARCHAR(20),
  dept_id    INT,
  salary     INT,
  manager_id INT
);

-- Step 3: Data daalo
INSERT INTO departments (dept_id, dept_name, city) VALUES
(1, 'IT',      'Delhi'),
(2, 'HR',      'Mumbai'),
(3, 'Sales',   'Delhi'),
(4, 'Finance', 'Pune');

INSERT INTO employees (emp_id, name, dept_id, salary, manager_id) VALUES
(1, 'Amit',   1,    90000, NULL),
(2, 'Riya',   1,    60000, 1),
(3, 'Karan',  1,    60000, 1),
(4, 'Neha',   2,    40000, 1),
(5, 'Rohit',  2,    50000, 4),
(6, 'Pooja',  3,    70000, 1),
(7, 'Vikas',  3,    30000, 6),
(8, 'Simran', NULL, 40000, 6);
GO

-- Step 4: Check karo
SELECT * FROM departments;
SELECT * FROM employees;
