/* =====================================================================
   SQL SET OPERATIONS PRACTICE  (SQL Server)
   Dataset : SetOperationsDB  (4 tables, 10 rows each)
   Setup   : run create_tables.sql first

   Tables (same 10 columns in all 4)
     customers_jan, customers_feb, customers_mar, customers_apr
     (customer_id, customer_name, gender, age, city, state,
      email, phone, membership, signup_date)

   Operators
     UNION       Combine both results + remove duplicates
     UNION ALL   Combine both results + keep duplicates
     INTERSECT   Only rows found in BOTH results
     EXCEPT      Rows in the FIRST result that are NOT in the second

   Rules
     - Both SELECTs must have the same number of columns, in the same
       order, with compatible data types.
     - Column names in the result come from the FIRST SELECT.
     - ORDER BY can only be written once, at the very end.
     - Rows are compared on ALL selected columns, not just the id.

   Sections (5 questions each)
     1. UNION       Q1  - Q5
     2. UNION ALL   Q6  - Q10
     3. INTERSECT   Q11 - Q15
     4. EXCEPT      Q16 - Q20

   Each question: question -> solution -> expected result.
   Try writing the query yourself before looking at the solution.
   ===================================================================== */



/* =====================================================================
   1. UNION
   Combines the results of two SELECTs and removes duplicate rows.
   ===================================================================== */

-- Q1. List every customer who shopped in January or February.
--     Each customer should appear only once.
SELECT customer_id, customer_name FROM customers_jan
UNION
SELECT customer_id, customer_name FROM customers_feb
ORDER BY customer_id;
-- Expected: 15 rows (customer_id: 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115)

-- Q2. List the distinct cities of customers who shopped in January
--     or April.
SELECT city FROM customers_jan
UNION
SELECT city FROM customers_apr
ORDER BY city;
-- Expected: 10 rows
--   Ahmedabad
--   Bengaluru
--   Chennai
--   Delhi
--   Hyderabad
--   Jaipur
--   Kolkata
--   Lucknow
--   Mumbai
--   Pune

-- Q3. List every customer who shopped in any month from January to April.
--     Each customer should appear only once.
SELECT customer_id, customer_name FROM customers_jan
UNION
SELECT customer_id, customer_name FROM customers_feb
UNION
SELECT customer_id, customer_name FROM customers_mar
UNION
SELECT customer_id, customer_name FROM customers_apr
ORDER BY customer_id;
-- Expected: 22 rows (customer_id: 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122)

-- Q4. List customer_id, customer_name and city of everyone who shopped in
--     March or April. Why does customer 107 appear twice?
--     Answer: 107 lived in Bengaluru in March and Pune in April. The rows
--     are different, so UNION keeps both.
SELECT customer_id, customer_name, city FROM customers_mar
UNION
SELECT customer_id, customer_name, city FROM customers_apr
ORDER BY customer_id;
-- Expected: 18 rows (customer_id: 101, 102, 103, 104, 105, 107, 107, 109, 111, 113, 115, 116, 117, 118, 119, 120, 121, 122)

-- Q5. List all Premium members who shopped in any of the four months.
SELECT customer_id, customer_name, membership FROM customers_jan WHERE membership = 'Premium'
UNION
SELECT customer_id, customer_name, membership FROM customers_feb WHERE membership = 'Premium'
UNION
SELECT customer_id, customer_name, membership FROM customers_mar WHERE membership = 'Premium'
UNION
SELECT customer_id, customer_name, membership FROM customers_apr WHERE membership = 'Premium'
ORDER BY customer_id;
-- Expected: 4 rows
--   105 | Karan Singh | Premium
--   110 | Pooja Mehta | Premium
--   115 | Suresh Kulkarni | Premium
--   122 | Tanvi Mehta | Premium



/* =====================================================================
   2. UNION ALL
   Combines the results of two SELECTs and keeps every row, including
   duplicates. Faster than UNION because it does not check for duplicates.
   ===================================================================== */

-- Q6. List every customer from January and February, keeping duplicates.
--     Compare the row count with Q1.
SELECT customer_id, customer_name FROM customers_jan
UNION ALL
SELECT customer_id, customer_name FROM customers_feb
ORDER BY customer_id;
-- Expected: 20 rows (customer_id: 101, 102, 103, 104, 105, 106, 106, 107, 107, 108, 108, 109, 109, 110, 110, 111, 112, 113, 114, 115)

-- Q7. Show all four months in one list with a month column, sorted by
--     customer, so you can see which months each customer shopped in.
SELECT customer_id, customer_name, 'Jan' AS shop_month FROM customers_jan
UNION ALL
SELECT customer_id, customer_name, 'Feb' FROM customers_feb
UNION ALL
SELECT customer_id, customer_name, 'Mar' FROM customers_mar
UNION ALL
SELECT customer_id, customer_name, 'Apr' FROM customers_apr
ORDER BY customer_id;
-- Expected: 40 rows (customer_id: 101, 101, 102, 102, 103, 103, 104, 104, 105, 105, 106, 106, 107, 107, 107, 107, 108, 108, 109, 109, 109, 110, 110, 111, 111, 111, 112, 113, 113, 114, 115, 115, 116, 116, 117, 118, 119, 120, 121, 122)

-- Q8. Count in how many months each customer shopped (January to April).
SELECT customer_id, customer_name, COUNT(*) AS months_shopped
FROM (
    SELECT customer_id, customer_name FROM customers_jan
    UNION ALL
    SELECT customer_id, customer_name FROM customers_feb
    UNION ALL
    SELECT customer_id, customer_name FROM customers_mar
    UNION ALL
    SELECT customer_id, customer_name FROM customers_apr
) AS all_months
GROUP BY customer_id, customer_name
ORDER BY months_shopped DESC, customer_id;
-- Expected: 22 rows (customer_id: 107, 109, 111, 101, 102, 103, 104, 105, 106, 108, 110, 113, 115, 116, 112, 114, 117, 118, 119, 120, 121, 122)

-- Q9. Find customers who shopped in at least 3 of the 4 months.
SELECT customer_id, customer_name, COUNT(*) AS months_shopped
FROM (
    SELECT customer_id, customer_name FROM customers_jan
    UNION ALL
    SELECT customer_id, customer_name FROM customers_feb
    UNION ALL
    SELECT customer_id, customer_name FROM customers_mar
    UNION ALL
    SELECT customer_id, customer_name FROM customers_apr
) AS all_months
GROUP BY customer_id, customer_name
HAVING COUNT(*) >= 3
ORDER BY customer_id;
-- Expected: 3 rows
--   107 | Vikram Nair | 4
--   109 | Rahul Yadav | 3
--   111 | Arjun Kapoor | 3

-- Q10. Count the total number of customer visits from each city across
--      all four months.
SELECT city, COUNT(*) AS total_visits
FROM (
    SELECT city FROM customers_jan
    UNION ALL
    SELECT city FROM customers_feb
    UNION ALL
    SELECT city FROM customers_mar
    UNION ALL
    SELECT city FROM customers_apr
) AS all_months
GROUP BY city
ORDER BY total_visits DESC, city;
-- Expected: 10 rows
--   Delhi | 6
--   Kolkata | 5
--   Mumbai | 5
--   Pune | 5
--   Bengaluru | 4
--   Lucknow | 4
--   Ahmedabad | 3
--   Chennai | 3
--   Jaipur | 3
--   Hyderabad | 2



/* =====================================================================
   3. INTERSECT
   Returns only the rows that appear in BOTH results.
   ===================================================================== */

-- Q11. Find customers who shopped in both January and February.
SELECT * FROM customers_jan
INTERSECT
SELECT * FROM customers_feb
ORDER BY customer_id;
-- Expected: 5 rows
--   106 | Ananya Iyer | Female | 25
--   107 | Vikram Nair | Male | 37
--   108 | Meera Joshi | Female | 31
--   109 | Rahul Yadav | Male | 26
--   110 | Pooja Mehta | Female | 44

-- Q12. Find customers who shopped in all three months: January, February
--      and March.
SELECT customer_id, customer_name FROM customers_jan
INTERSECT
SELECT customer_id, customer_name FROM customers_feb
INTERSECT
SELECT customer_id, customer_name FROM customers_mar
ORDER BY customer_id;
-- Expected: 2 rows
--   107 | Vikram Nair
--   109 | Rahul Yadav

-- Q13. Find customers whose FULL row is the same in March and April
--      (use SELECT *).
SELECT * FROM customers_mar
INTERSECT
SELECT * FROM customers_apr
ORDER BY customer_id;
-- Expected: 2 rows
--   111 | Arjun Kapoor | Male | 33
--   116 | Neha Chopra | Female | 30

-- Q14. Find customers who shopped in both March and April, comparing only
--      customer_id and customer_name. Why is 107 here but not in Q13?
--      Answer: Q13 also compares city. 107's city changed, so the full
--      rows do not match.
SELECT customer_id, customer_name FROM customers_mar
INTERSECT
SELECT customer_id, customer_name FROM customers_apr
ORDER BY customer_id;
-- Expected: 3 rows
--   107 | Vikram Nair
--   111 | Arjun Kapoor
--   116 | Neha Chopra

-- Q15. Find the cities that had customers in both January and April.
SELECT city FROM customers_jan
INTERSECT
SELECT city FROM customers_apr
ORDER BY city;
-- Expected: 7 rows
--   Chennai
--   Delhi
--   Hyderabad
--   Jaipur
--   Kolkata
--   Mumbai
--   Pune



/* =====================================================================
   4. EXCEPT
   Returns rows from the FIRST result that are NOT in the second.
   Order matters: A EXCEPT B is not the same as B EXCEPT A.
   ===================================================================== */

-- Q16. Find customers who shopped in January but not in February.
SELECT customer_id, customer_name FROM customers_jan
EXCEPT
SELECT customer_id, customer_name FROM customers_feb
ORDER BY customer_id;
-- Expected: 5 rows
--   101 | Aarav Sharma
--   102 | Priya Verma
--   103 | Rohan Gupta
--   104 | Sneha Reddy
--   105 | Karan Singh

-- Q17. Find customers who shopped in February but not in January.
--      Compare with Q16 to see why the order matters.
SELECT customer_id, customer_name FROM customers_feb
EXCEPT
SELECT customer_id, customer_name FROM customers_jan
ORDER BY customer_id;
-- Expected: 5 rows
--   111 | Arjun Kapoor
--   112 | Divya Rao
--   113 | Nikhil Das
--   114 | Isha Patel
--   115 | Suresh Kulkarni

-- Q18. Find January customers who did not shop in February or March.
SELECT customer_id, customer_name FROM customers_jan
EXCEPT
SELECT customer_id, customer_name FROM customers_feb
EXCEPT
SELECT customer_id, customer_name FROM customers_mar
ORDER BY customer_id;
-- Expected: 2 rows
--   102 | Priya Verma
--   104 | Sneha Reddy

-- Q19. Find new customers in April: customers who did not shop in
--      January, February or March.
SELECT customer_id, customer_name FROM customers_apr
EXCEPT
SELECT customer_id, customer_name FROM customers_jan
EXCEPT
SELECT customer_id, customer_name FROM customers_feb
EXCEPT
SELECT customer_id, customer_name FROM customers_mar
ORDER BY customer_id;
-- Expected: 5 rows
--   118 | Riya Bose
--   119 | Deepak Pandey
--   120 | Kavya Nair
--   121 | Yash Agarwal
--   122 | Tanvi Mehta

-- Q20. Find April rows that do not exactly match any March row
--      (use SELECT *). Why does 107 appear even though 107 shopped in March?
--      Answer: 107's city is different in April, so the full row is new.
SELECT * FROM customers_apr
EXCEPT
SELECT * FROM customers_mar
ORDER BY customer_id;
-- Expected: 8 rows
--   102 | Priya Verma | Female | 34
--   104 | Sneha Reddy | Female | 29
--   107 | Vikram Nair | Male | 37
--   118 | Riya Bose | Female | 24
--   119 | Deepak Pandey | Male | 46
--   120 | Kavya Nair | Female | 32
--   121 | Yash Agarwal | Male | 29
--   122 | Tanvi Mehta | Female | 38
