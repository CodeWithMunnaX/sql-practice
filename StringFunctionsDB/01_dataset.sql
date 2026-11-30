/* =====================================================================
   STRING FUNCTIONS PRACTICE - DATASET
   Database : SQL Server (2017 ya usse naya - TRIM ke liye zaroori hai)
   Table    : customers  (ek online store ke 20 customers)
   ---------------------------------------------------------------------
   NOTE: Data mein JAAN-BOOJH KE kuch "gande" (messy) values rakhe gaye hain
         taaki TRIM, UPPER, LOWER, REPLACE practice ho sake. Real life mein
         data aisa hi aata hai:
           - kuch names/cities ke aage-peeche extra spaces hain
               ('  Priya', 'Sneha ', '  Siddharth  ', ' Pune ', 'Mishra ')
           - kuch values galat case mein hain
               ('amit', 'VIKRAM', 'chennai', 'MUMBAI', 'hyderabad',
                'SNEHA.KULKARNI@GMAIL.COM')
           - phone numbers mein dash (-) hai  ('98201-45678')
   customer_code ka format :  CITY-YEAR-SERIAL   e.g.  MUM-2021-0001
   ===================================================================== */

-- Step 1: Database banao (agar pehle se hai to ye 2 line skip kar do)
CREATE DATABASE StringPractice;
GO
USE StringPractice;
GO

-- Step 2: Table banao
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id    INT PRIMARY KEY,
    customer_code  VARCHAR(20),
    first_name     VARCHAR(50),
    last_name      VARCHAR(50),
    email          VARCHAR(100),
    phone          VARCHAR(20),
    city           VARCHAR(50),
    state          VARCHAR(50),
    join_date      DATE
);

-- Step 3: Data insert karo
INSERT INTO customers (customer_id, customer_code, first_name, last_name, email, phone, city, state, join_date) VALUES
(1,  'MUM-2021-0001', 'Rahul',         'Sharma',     'rahul.sharma@gmail.com',       '98201-45678', 'Mumbai',     'Maharashtra',    '2021-03-15'),
(2,  'DEL-2021-0002', '  Priya',       'Verma',      'priya.verma92@yahoo.com',      '98110-23456', 'Delhi',      'Delhi',          '2021-05-22'),
(3,  'BLR-2022-0003', 'amit',          'Patel',      'amit.patel@outlook.com',       '99001-87654', 'Bengaluru',  'Karnataka',      '2022-01-10'),
(4,  'PUN-2022-0004', 'Sneha ',        'Kulkarni',   'SNEHA.KULKARNI@GMAIL.COM',     '97654-11223', ' Pune ',     'Maharashtra',    '2022-02-18'),
(5,  'HYD-2022-0005', 'Mohammed',      'Irfan',      'irfan.mohd@gmail.com',         '98480-33445', 'Hyderabad',  'Telangana',      '2022-04-05'),
(6,  'CHE-2022-0006', 'Lakshmi',       'Narayanan',  'lakshmi.n@rediffmail.com',     '94440-55667', 'chennai',    'Tamil Nadu',     '2022-06-30'),
(7,  'KOL-2022-0007', 'Ananya',        'Banerjee',   'ananya.banerjee@gmail.com',    '98300-77889', 'Kolkata',    'West Bengal',    '2022-08-12'),
(8,  'JAI-2023-0008', 'VIKRAM',        'Rathore',    'vikram.rathore@yahoo.com',     '94140-99001', 'Jaipur',     'Rajasthan',      '2023-01-25'),
(9,  'AHM-2023-0009', 'Neha',          'Shah',       'neha.shah@gmail.com',          '98250-12121', 'Ahmedabad',  'Gujarat',        '2023-02-14'),
(10, 'LKO-2023-0010', 'Arjun',         'Mishra ',    'arjun.mishra@outlook.com',     '94150-34343', 'Lucknow',    'Uttar Pradesh',  '2023-03-08'),
(11, 'MUM-2023-0011', 'Pooja',         'Iyer',       'pooja.iyer@gmail.com',         '98190-56565', 'MUMBAI',     'Maharashtra',    '2023-04-19'),
(12, 'DEL-2023-0012', 'Karan',         'Malhotra',   'karan.malhotra@yahoo.com',     '98710-78787', 'Delhi',      'Delhi',          '2023-05-27'),
(13, 'BLR-2023-0013', 'Divya',         'Reddy',      'divya.reddy@gmail.com',        '99860-90909', 'Bengaluru',  'Karnataka',      '2023-07-03'),
(14, 'CHD-2023-0014', 'Harpreet',      'Kaur',       'harpreet.kaur@rediffmail.com', '98140-24680', 'Chandigarh', 'Punjab',         '2023-08-21'),
(15, 'IND-2024-0015', 'Rohit',         'Jain',       'rohit.jain@gmail.com',         '98260-13579', 'Indore',     'Madhya Pradesh', '2024-01-09'),
(16, 'KOC-2024-0016', 'Anjali',        'Menon',      'anjali.menon@outlook.com',     '94470-86420', 'Kochi',      'Kerala',         '2024-02-11'),
(17, 'PUN-2024-0017', '  Siddharth  ', 'Deshpande',  'siddharth.d@gmail.com',        '98220-97531', 'Pune',       'Maharashtra',    '2024-03-17'),
(18, 'HYD-2024-0018', 'Kavya',         'Rao',        'kavya.rao@yahoo.com',          '98490-11335', 'hyderabad',  'Telangana',      '2024-05-02'),
(19, 'NGP-2024-0019', 'Aditya',        'Joshi',      'aditya.joshi@gmail.com',       '97120-22446', 'Nagpur',     'Maharashtra',    '2024-06-23'),
(20, 'PAT-2024-0020', 'Ritika',        'Sinha',      'ritika.sinha@outlook.com',     '99340-55778', 'Patna',      'Bihar',          '2024-08-14');

-- Step 4: Check karo data aa gaya
SELECT * FROM customers;
