/* =====================================================================
   SUBQUERIES - LECTURE KI SAARI QUERIES
   Database : SQL Server
   Pehle 01_dataset.sql run karo, phir ye queries ek-ek karke chalao.
   Har query ke neeche uska result likha hai.

     1. Subquery kya hai
     2. Types         : Scalar, Row, Table
     3. FROM mein subquery
     4. SELECT mein subquery
     5. JOIN mein subquery
     6. WHERE mein subquery ( = )
     7. WHERE mein IN
     8. WHERE mein ANY
   ===================================================================== */

USE SubQueriesDB;
GO

/* ---------------------------------------------------------------------
   1. SUBQUERY KYA HAI
   Question: Riya se zyada salary kis-kis ki hai?
   --------------------------------------------------------------------- */

-- Bina subquery: do alag queries
SELECT salary
FROM employees
WHERE name = 'Riya';
-- Result: 60000

SELECT *
FROM employees
WHERE salary > 60000;
-- Result: Amit (90000), Pooja (70000)

-- Subquery ke saath: ek hi query. Pehle inner query, phir outer query.
SELECT *
FROM employees
WHERE salary > (
    SELECT salary
    FROM employees
    WHERE name = 'Riya'
);
-- Result: Amit (90000), Pooja (70000)


/* ---------------------------------------------------------------------
   2. SUBQUERY KE TYPES
   --------------------------------------------------------------------- */

-- Scalar: ek value
SELECT MAX(salary) AS max_salary
FROM employees;
-- Result: 90000

-- Row: ek column, multiple rows (list)
SELECT salary
FROM employees
WHERE dept_id = 1;
-- Result: 90000, 60000, 60000

-- Table: multiple columns aur multiple rows
SELECT name, salary
FROM employees;
-- Result: 8 rows


/* ---------------------------------------------------------------------
   3. FROM MEIN SUBQUERY  (result ek temporary table ban jata hai)
   Alias (AS t) dena zaroori hai.
   --------------------------------------------------------------------- */

-- Question: Kin departments ki average salary 50000 se zyada hai?
SELECT t.dept_id, t.avg_salary
FROM (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) AS t
WHERE t.avg_salary > 50000;
-- Result: dept 1 -> 70000

-- Question: Kis department mein 2 se zyada log hain?
SELECT t.dept_id, t.total_emp
FROM (
    SELECT dept_id, COUNT(*) AS total_emp
    FROM employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) AS t
WHERE t.total_emp > 2;
-- Result: dept 1 -> 3


/* ---------------------------------------------------------------------
   4. SELECT MEIN SUBQUERY  (extra column dikhane ke liye)
   --------------------------------------------------------------------- */

-- Question: Har employee ke saath company ki average salary dikhao.
SELECT name, salary,
    (SELECT AVG(salary) FROM employees) AS avg_salary
FROM employees;
-- Result: 8 rows, avg_salary = 55000 har row mein

-- Question: Har employee ke saath company ki sabse badi salary dikhao.
SELECT name, salary,
    (SELECT MAX(salary) FROM employees) AS max_salary
FROM employees;
-- Result: 8 rows, max_salary = 90000 har row mein


/* ---------------------------------------------------------------------
   5. JOIN MEIN SUBQUERY
   Question: Har employee ke saath uske department ki max salary dikhao.
   --------------------------------------------------------------------- */
SELECT e.name, e.salary, t.max_salary
FROM employees e
JOIN (
    SELECT dept_id, MAX(salary) AS max_salary
    FROM employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) AS t
ON e.dept_id = t.dept_id;
-- Result: 7 rows (Simran nahi aayegi, uska dept_id NULL hai)


/* ---------------------------------------------------------------------
   6. WHERE MEIN SUBQUERY  ( = tab, jab subquery EK value de )
   Question: HR department mein kaun-kaun hai?
   --------------------------------------------------------------------- */
SELECT name
FROM employees
WHERE dept_id = (
    SELECT dept_id
    FROM departments
    WHERE dept_name = 'HR'
);
-- Result: Neha, Rohit


/* ---------------------------------------------------------------------
   7. WHERE MEIN IN  (jab subquery list de)
   --------------------------------------------------------------------- */

-- Question: Kin departments mein kisi ki salary 50000 se zyada hai?
SELECT dept_name
FROM departments
WHERE dept_id IN (
    SELECT dept_id
    FROM employees
    WHERE salary > 50000
);
-- Result: IT, Sales

-- Question: Rohit aur Karan ke departments mein kaun-kaun hai?
SELECT name, dept_id
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM employees
    WHERE name IN ('Rohit', 'Karan')
);
-- Result: Amit, Riya, Karan, Neha, Rohit


/* ---------------------------------------------------------------------
   8. WHERE MEIN ANY  ( > ANY = list ki sabse chhoti value se badi )
   Question: Dept 2 ke kisi bhi ek employee se zyada salary kiski hai?
   --------------------------------------------------------------------- */
SELECT name, salary
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE dept_id = 2
);
-- List: 40000, 50000   ->   salary > 40000
-- Result: Amit, Riya, Karan, Rohit, Pooja
