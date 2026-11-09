/* =====================================================================
   SetOperationsDB  (SQL Server)
   4 tables, 10 rows each, 10 columns each - all with the SAME columns,
   so they can be combined with UNION, UNION ALL, INTERSECT and EXCEPT.

   Each table = customers who shopped in that month (2024).

     customers_jan   customers_feb   customers_mar   customers_apr

   Columns (same in all 4 tables):
     customer_id, customer_name, gender, age, city, state,
     email, phone, membership, signup_date

   Overlaps (customer_id):
     jan : 101-110
     feb : 106-115                      (106-110 also in jan)
     mar : 101,103,105,107,109,111,113,115,116,117
     apr : 102,104,107,111,116,118-122

   Note: customer 107 moved from Bengaluru to Pune in April.
         Same customer_id, but the row is different -> good for seeing
         how INTERSECT / EXCEPT compare the WHOLE row, not just the id.
   ===================================================================== */

DROP TABLE IF EXISTS customers_jan;
DROP TABLE IF EXISTS customers_feb;
DROP TABLE IF EXISTS customers_mar;
DROP TABLE IF EXISTS customers_apr;

CREATE TABLE customers_jan (
    customer_id    INT PRIMARY KEY,
    customer_name  VARCHAR(50),
    gender         VARCHAR(10),
    age            INT,
    city           VARCHAR(30),
    state          VARCHAR(30),
    email          VARCHAR(100),
    phone          VARCHAR(15),
    membership     VARCHAR(20),
    signup_date    DATE
);

-- Same structure for the other three months
SELECT * INTO customers_feb FROM customers_jan WHERE 1 = 0;
SELECT * INTO customers_mar FROM customers_jan WHERE 1 = 0;
SELECT * INTO customers_apr FROM customers_jan WHERE 1 = 0;

-- Change the folder path below if your SetOperationsDB folder is somewhere else
BULK INSERT customers_jan
FROM 'C:\Users\MeanderSoftware\Desktop\SQL\SetOperationsDB\customers_jan.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a');

BULK INSERT customers_feb
FROM 'C:\Users\MeanderSoftware\Desktop\SQL\SetOperationsDB\customers_feb.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a');

BULK INSERT customers_mar
FROM 'C:\Users\MeanderSoftware\Desktop\SQL\SetOperationsDB\customers_mar.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a');

BULK INSERT customers_apr
FROM 'C:\Users\MeanderSoftware\Desktop\SQL\SetOperationsDB\customers_apr.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a');

-- Check: each table should have 10 rows
SELECT * FROM customers_jan;
SELECT * FROM customers_feb;
SELECT * FROM customers_mar;
SELECT * FROM customers_apr;
