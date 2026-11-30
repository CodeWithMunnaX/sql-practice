/* =====================================================================
   STRING FUNCTIONS - 45 PRACTICE QUESTIONS (Question + Answer)
   Database : SQL Server 2017+
   Pehle 01_dataset.sql run karo (ya customers.csv import karo),
   phir ye queries ek-ek karke chalao.

   Har question 2 language mein hai:
     [EN] = English
     [HI] = Hinglish

   String Functions
   ├── Manipulation : CONCAT, UPPER, LOWER, TRIM, REPLACE
   ├── Calculation  : LEN
   └── Extraction   : LEFT, RIGHT, SUBSTRING

   Har function ke 5 questions hain - easy se shuru, dheere-dheere tough.
   ===================================================================== */

USE StringPractice;
GO


/* =====================================================================
   1) CONCAT  →  multiple strings ko jodkar ek value banata hai
                 (combines multiple strings into one value)
      Syntax : CONCAT(value1, value2, value3, ...)
      Note   : CONCAT NULL ko empty string ('') maan leta hai,
               jabki '+' operator NULL dega.
   ===================================================================== */

-- Q1. [EN] Show the full name of every customer (first_name + space + last_name).
--     [HI] Har customer ka full name dikhao (first_name + space + last_name).
SELECT customer_id,
       CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;
-- Output (sample): Rahul Sharma, Priya Verma, amit Patel ...


-- Q2. [EN] Create a label for each customer in the format "Name - City".
--     [HI] Har customer ke liye "Name - City" format mein ek label banao.
SELECT CONCAT(first_name, ' ', last_name, ' - ', city) AS customer_label
FROM customers;
-- Output (sample): Rahul Sharma - Mumbai


-- Q3. [EN] Show the customer's name with their customer_code in brackets.
--     [HI] Name ke saath bracket mein customer_code dikhao.
--     Example: Rahul Sharma (MUM-2021-0001)
SELECT CONCAT(first_name, ' ', last_name, ' (', customer_code, ')') AS name_with_code
FROM customers;


-- Q4. [EN] Build a sentence for each customer like: "Rahul lives in Mumbai, Maharashtra".
--     [HI] Har customer ke liye ek sentence banao: "Rahul lives in Mumbai, Maharashtra".
SELECT CONCAT(first_name, ' lives in ', city, ', ', state) AS about_customer
FROM customers;


-- Q5. [EN] Add India's country code "+91 " before the phone number and
--          show it together with the join date.
--     [HI] Phone number ke aage India ka country code "+91 " lagao
--          aur join_date ke saath ek message banao.
--     Example: +91 98201-45678 | Joined on 2021-03-15
SELECT first_name,
       CONCAT('+91 ', phone, ' | Joined on ', join_date) AS contact_info
FROM customers;
-- Note: CONCAT date ko khud text mein convert kar deta hai, CAST ki zaroorat nahi.



/* =====================================================================
   2) UPPER  →  saare letters CAPITAL kar deta hai
                (converts all letters to uppercase)
      Syntax : UPPER(string)
   ===================================================================== */

-- Q1. [EN] Show every customer's first_name in uppercase.
--     [HI] Saare customers ke first_name capital letters mein dikhao.
SELECT first_name,
       UPPER(first_name) AS first_name_upper
FROM customers;
-- Output (sample): amit → AMIT, Rahul → RAHUL


-- Q2. [EN] Show the city in uppercase
--          (notice how 'chennai', 'MUMBAI', 'hyderabad' all become consistent).
--     [HI] City ko capital letters mein dikhao
--          (dekho 'chennai', 'MUMBAI', 'hyderabad' sab ek jaise ho jayenge).
SELECT city,
       UPPER(city) AS city_upper
FROM customers;


-- Q3. [EN] Show the full name completely in uppercase.
--     [HI] Full name ko poora CAPITAL mein dikhao.
SELECT UPPER(CONCAT(first_name, ' ', last_name)) AS full_name_upper
FROM customers;
-- Output (sample): RAHUL SHARMA


-- Q4. [EN] Find all customers from Mumbai, no matter how the city is written
--          ('Mumbai', 'MUMBAI', 'mumbai').
--     [HI] Mumbai ke saare customers nikalo - city chahe kisi bhi case mein likhi ho
--          ('Mumbai', 'MUMBAI', 'mumbai').
SELECT customer_id, first_name, city
FROM customers
WHERE UPPER(TRIM(city)) = 'MUMBAI';
-- Output: 2 rows → Rahul (Mumbai), Pooja (MUMBAI)
-- Note: SQL Server ka default collation case-insensitive hota hai, lekin
--       UPPER lagana safe practice hai (case-sensitive DB mein bhi chalega).


-- Q5. [EN] Show the name in "SURNAME, Firstname" format (like on forms / ID cards).
--     [HI] Name ko "SURNAME, Firstname" format mein dikhao (jaise forms/ID cards par hota hai).
--     Example: SHARMA, Rahul
SELECT CONCAT(UPPER(last_name), ', ', first_name) AS formal_name
FROM customers;



/* =====================================================================
   3) LOWER  →  saare letters small kar deta hai
                (converts all letters to lowercase)
      Syntax : LOWER(string)
   ===================================================================== */

-- Q1. [EN] Show all emails in lowercase (Sneha's email is fully uppercase - fix it).
--     [HI] Saare emails small letters mein dikhao (Sneha ka email poora capital mein hai - use theek karo).
SELECT email,
       LOWER(email) AS email_clean
FROM customers;
-- Output (sample): SNEHA.KULKARNI@GMAIL.COM → sneha.kulkarni@gmail.com


-- Q2. [EN] Show both city and state in lowercase.
--     [HI] City aur state dono ko small letters mein dikhao.
SELECT LOWER(city)  AS city_lower,
       LOWER(state) AS state_lower
FROM customers;


-- Q3. [EN] Create a username for each customer: firstname.lastname (all lowercase).
--     [HI] Har customer ka username banao: firstname.lastname (sab small mein).
--     Example: rahul.sharma
SELECT first_name, last_name,
       LOWER(CONCAT(TRIM(first_name), '.', TRIM(last_name))) AS username
FROM customers;
-- Note: TRIM isliye lagaya kyunki '  Priya' aur 'Mishra ' mein extra spaces hain.


-- Q4. [EN] Find all customers who use Gmail (whatever case the email is written in).
--     [HI] Gmail use karne wale saare customers nikalo (email chahe kisi bhi case mein ho).
SELECT customer_id, first_name, email
FROM customers
WHERE LOWER(email) LIKE '%@gmail.com';
-- Output: 10 rows (Sneha ka capital wala email bhi aayega)


-- Q5. [EN] Find the customer named 'vikram' - in the database the name is stored as 'VIKRAM'.
--     [HI] 'vikram' naam ke customer ko dhoondo - database mein naam 'VIKRAM' likha hai.
SELECT customer_id, first_name, last_name, city
FROM customers
WHERE LOWER(first_name) = 'vikram';
-- Output: 1 row → VIKRAM Rathore, Jaipur



/* =====================================================================
   4) TRIM  →  string ke aage aur peeche ke extra spaces hata deta hai
               (removes leading and trailing spaces)
      Syntax : TRIM(string)
      LTRIM  → sirf left (aage) ke spaces hatata hai
      RTRIM  → sirf right (peeche) ke spaces hatata hai
   ===================================================================== */

-- Q1. [EN] Remove the extra spaces from all first names.
--     [HI] Saare first names se extra spaces hatao.
--     (Brackets lagaye hain taaki spaces aankh se dikh sakein)
SELECT CONCAT('[', first_name, ']')       AS before_trim,
       CONCAT('[', TRIM(first_name), ']') AS after_trim
FROM customers;
-- Output (sample): [  Priya] → [Priya],  [Sneha ] → [Sneha]


-- Q2. [EN] Find the customers whose first_name has extra spaces (dirty data).
--     [HI] Woh customers dhoondo jinke first_name mein extra spaces hain (dirty data).
SELECT customer_id,
       CONCAT('[', first_name, ']') AS first_name
FROM customers
WHERE DATALENGTH(first_name) <> DATALENGTH(TRIM(first_name));
-- Output: 3 rows → Priya, Sneha, Siddharth
-- Note: yahan '=' ki jagah DATALENGTH use kiya kyunki SQL Server '=' compare
--       karte waqt peeche (trailing) ke spaces ignore kar deta hai.


-- Q3. [EN] Find all customers from Pune. First try without TRIM, then with TRIM.
--     [HI] Pune ke saare customers nikalo. Pehle bina TRIM ke try karo, phir TRIM ke saath.
SELECT customer_id, first_name, city
FROM customers
WHERE city = 'Pune';                 -- sirf 1 row (Siddharth) - ' Pune ' miss ho gaya!

SELECT customer_id, first_name, city
FROM customers
WHERE TRIM(city) = 'Pune';           -- 2 rows (Sneha + Siddharth) ✔


-- Q4. [EN] Build a clean full name by trimming both first_name and last_name.
--     [HI] Saaf-suthra full name banao - first_name aur last_name dono ko TRIM karke.
SELECT CONCAT('[', CONCAT(first_name, ' ', last_name), ']')             AS messy_name,
       CONCAT('[', CONCAT(TRIM(first_name), ' ', TRIM(last_name)), ']') AS clean_name
FROM customers;
-- Output (sample): [  Priya Verma] → [Priya Verma],  [Arjun Mishra ] → [Arjun Mishra]


-- Q5. [EN] Compare LTRIM, RTRIM and TRIM on Siddharth's name ('  Siddharth  ').
--     [HI] Siddharth ke naam ('  Siddharth  ') par LTRIM, RTRIM aur TRIM teeno ka farak dekho.
SELECT CONCAT('[', first_name, ']')        AS original,
       CONCAT('[', LTRIM(first_name), ']') AS ltrim_result,
       CONCAT('[', RTRIM(first_name), ']') AS rtrim_result,
       CONCAT('[', TRIM(first_name), ']')  AS trim_result
FROM customers
WHERE customer_id = 17;
-- Output: [  Siddharth  ] | [Siddharth  ] | [  Siddharth] | [Siddharth]



/* =====================================================================
   5) REPLACE  →  string ke andar ek text ko doosre text se badal deta hai
                  (replaces one piece of text with another)
      Syntax : REPLACE(string, old_text, new_text)
   ===================================================================== */

-- Q1. [EN] Remove the dash (-) from the phone numbers.
--     [HI] Phone numbers se dash (-) hata do.
SELECT phone,
       REPLACE(phone, '-', '') AS phone_clean
FROM customers;
-- Output (sample): 98201-45678 → 9820145678


-- Q2. [EN] Replace the dash (-) in customer_code with a slash (/).
--     [HI] customer_code mein dash (-) ki jagah slash (/) lagao.
SELECT customer_code,
       REPLACE(customer_code, '-', '/') AS new_code
FROM customers;
-- Output (sample): MUM-2021-0001 → MUM/2021/0001


-- Q3. [EN] The company wants to move Yahoo users to Gmail.
--          Show the Yahoo emails with the domain changed from 'yahoo.com' to 'gmail.com'.
--     [HI] Company ne decide kiya ki yahoo users ko gmail par shift karna hai.
--          Yahoo emails ka domain 'yahoo.com' se 'gmail.com' kar ke dikhao.
SELECT first_name, email,
       REPLACE(email, 'yahoo.com', 'gmail.com') AS new_email
FROM customers
WHERE email LIKE '%yahoo.com';
-- Output: 4 rows → Priya, Vikram, Karan, Kavya


-- Q4. [EN] The report needs short state names: show 'MH' instead of 'Maharashtra'.
--     [HI] Report mein state ka short form chahiye: 'Maharashtra' ki jagah 'MH' dikhao.
SELECT first_name, city,
       REPLACE(state, 'Maharashtra', 'MH') AS state_short
FROM customers;
-- Output: Maharashtra wale 5 customers ke aage 'MH', baaki states same rahenge


-- Q5. [EN] Remove ALL spaces from first_name using REPLACE (an alternative to TRIM).
--     [HI] first_name mein se SAARE spaces hata do (REPLACE se - TRIM ka alternative).
SELECT CONCAT('[', first_name, ']')                    AS original,
       CONCAT('[', REPLACE(first_name, ' ', ''), ']')  AS no_spaces
FROM customers;
-- Note: TRIM sirf aage-peeche ke spaces hatata hai, REPLACE beech ke spaces bhi
--       hata deta hai (isliye 'Tamil Nadu' jaise values par dhyan se use karo).



/* =====================================================================
   6) LEN  →  string mein kitne characters hain, ye batata hai
              (returns the number of characters in a string)
      Syntax : LEN(string)
      Note   : LEN peeche (trailing) ke spaces COUNT NAHI karta,
               lekin aage (leading) ke spaces count karta hai.
   ===================================================================== */

-- Q1. [EN] Show the length of each customer's first_name.
--     [HI] Har customer ke first_name ki length dikhao.
SELECT first_name,
       LEN(first_name) AS name_length
FROM customers;
-- Output (sample): Rahul → 5,  '  Priya' → 7 (aage ke 2 spaces bhi gine gaye)


-- Q2. [EN] Show the length of every email, with the longest email at the top.
--     [HI] Har email ki length dikhao, sabse lambi email upar.
SELECT email,
       LEN(email) AS email_length
FROM customers
ORDER BY email_length DESC;
-- Output: sabse upar harpreet.kaur@rediffmail.com (28)


-- Q3. [EN] Show customers whose first_name (without spaces) is longer than 6 characters.
--     [HI] Woh customers dikhao jinka first_name (spaces hata ke) 6 characters se zyada lamba hai.
SELECT customer_id,
       TRIM(first_name)      AS first_name,
       LEN(TRIM(first_name)) AS name_length
FROM customers
WHERE LEN(TRIM(first_name)) > 6;
-- Output: 4 rows → Mohammed (8), Lakshmi (7), Harpreet (8), Siddharth (9)


-- Q4. [EN] Show the TOP 3 customers with the longest first names.
--     [HI] Sabse lambe first_name wale TOP 3 customers dikhao.
SELECT TOP 3
       TRIM(first_name)      AS first_name,
       LEN(TRIM(first_name)) AS name_length
FROM customers
ORDER BY name_length DESC;
-- Output: Siddharth (9), Mohammed (8), Harpreet (8)


-- Q5. [EN] Compare LEN and DATALENGTH on Sneha ('Sneha ') and Siddharth ('  Siddharth  ').
--     [HI] LEN aur DATALENGTH ka farak dekho - Sneha ('Sneha ') aur Siddharth ('  Siddharth  ') par.
SELECT CONCAT('[', first_name, ']') AS first_name,
       LEN(first_name)        AS len_result,
       DATALENGTH(first_name) AS datalength_result
FROM customers
WHERE customer_id IN (4, 17);
-- Output:
--   [Sneha ]        → LEN = 5,  DATALENGTH = 6
--   [  Siddharth  ] → LEN = 11, DATALENGTH = 13
-- Matlab: LEN ne peeche ke spaces chhod diye, DATALENGTH ne sab gine.



/* =====================================================================
   7) LEFT  →  string ki shuruaat (left side) se N characters nikalta hai
               (extracts N characters from the start of a string)
      Syntax : LEFT(string, number_of_characters)
   ===================================================================== */

-- Q1. [EN] Extract the city code from customer_code (the first 3 characters).
--     [HI] customer_code se city code nikalo (pehle 3 characters).
SELECT customer_code,
       LEFT(customer_code, 3) AS city_code
FROM customers;
-- Output (sample): MUM-2021-0001 → MUM


-- Q2. [EN] Create initials for each customer (first letter of first_name + last_name).
--     [HI] Har customer ke initials banao (first_name + last_name ka pehla letter).
--     Example: Rahul Sharma → RS
SELECT first_name, last_name,
       UPPER(CONCAT(LEFT(TRIM(first_name), 1), LEFT(last_name, 1))) AS initials
FROM customers;
-- Note: TRIM zaroori hai - warna '  Priya' ka pehla character space aayega.


-- Q3. [EN] Show the first 5 digits of every phone number.
--     [HI] Har phone number ke pehle 5 digits dikhao.
SELECT phone,
       LEFT(phone, 5) AS first_five_digits
FROM customers;
-- Output (sample): 98201-45678 → 98201


-- Q4. [EN] Show the customers whose name starts with 'A'.
--     [HI] Woh customers dikhao jinka naam 'A' se shuru hota hai.
SELECT customer_id, TRIM(first_name) AS first_name, last_name
FROM customers
WHERE LEFT(TRIM(first_name), 1) = 'A';
-- Output: 5 rows → amit, Ananya, Arjun, Anjali, Aditya


-- Q5. [EN] Extract the username part of the email (the part before '@').
--     [HI] Email ka username part nikalo ('@' se pehle wala hissa).
--     Example: rahul.sharma@gmail.com → rahul.sharma
SELECT email,
       LEFT(email, CHARINDEX('@', email) - 1) AS email_username
FROM customers;
-- Note: CHARINDEX('@', email) batata hai ki '@' kis position par hai.
--       Uss se 1 kam characters LEFT se le liye.



/* =====================================================================
   8) RIGHT  →  string ke end (right side) se N characters nikalta hai
                (extracts N characters from the end of a string)
      Syntax : RIGHT(string, number_of_characters)
   ===================================================================== */

-- Q1. [EN] Extract the serial number from customer_code (the last 4 characters).
--     [HI] customer_code se serial number nikalo (last 4 characters).
SELECT customer_code,
       RIGHT(customer_code, 4) AS serial_no
FROM customers;
-- Output (sample): MUM-2021-0001 → 0001


-- Q2. [EN] Mask the phone number - show only the last 5 digits.
--     [HI] Phone number ko mask karo - sirf last 5 digits dikhao.
--     Example: 98201-45678 → XXXXX-45678
SELECT first_name,
       CONCAT('XXXXX-', RIGHT(phone, 5)) AS masked_phone
FROM customers;


-- Q3. [EN] Extract the email domain (the part after '@').
--     [HI] Email ka domain nikalo ('@' ke baad wala hissa).
--     Example: rahul.sharma@gmail.com → gmail.com
SELECT email,
       RIGHT(email, LEN(email) - CHARINDEX('@', email)) AS email_domain
FROM customers;
-- Logic: total length - '@' ki position = '@' ke baad kitne characters hain


-- Q4. [EN] Show the last 3 letters of every last_name.
--     [HI] Har last_name ke last 3 letters dikhao.
SELECT last_name,
       RIGHT(TRIM(last_name), 3) AS last_three
FROM customers;
-- Output (sample): Sharma → rma,  Kulkarni → rni
-- Note: 'Mishra ' ke peeche space hai, TRIM na karte to 'ra ' aata.


-- Q5. [EN] Use RIGHT to find all Gmail customers.
--     [HI] RIGHT ka use karke saare Gmail customers nikalo.
SELECT customer_id, first_name, email
FROM customers
WHERE RIGHT(LOWER(email), 9) = 'gmail.com';
-- Output: 10 rows ('gmail.com' mein 9 characters hain)



/* =====================================================================
   9) SUBSTRING  →  string ke BEECH se koi bhi hissa nikalta hai
                    (extracts any part of a string, from any position)
      Syntax : SUBSTRING(string, start_position, length)
      Note   : SQL Server mein position 1 se shuru hoti hai, 0 se nahi.
   ===================================================================== */

-- Q1. [EN] Extract the joining year from customer_code.
--     [HI] customer_code se joining year nikalo.
--     MUM-2021-0001 → position 5 se 4 characters = 2021
SELECT customer_code,
       SUBSTRING(customer_code, 5, 4) AS join_year
FROM customers;


-- Q2. [EN] Using customer_code, find the customers who joined in 2023.
--     [HI] customer_code ke basis par 2023 mein judne wale customers nikalo.
SELECT customer_id, first_name, customer_code
FROM customers
WHERE SUBSTRING(customer_code, 5, 4) = '2023';
-- Output: 7 rows (customer_id 8 se 14 tak)


-- Q3. [EN] Show the city in "Proper Case" - first letter capital, the rest lowercase.
--     [HI] City ko "Proper Case" mein dikhao - pehla letter capital, baaki small.
--     'chennai' → Chennai,  'MUMBAI' → Mumbai,  ' Pune ' → Pune
SELECT city,
       CONCAT(UPPER(LEFT(TRIM(city), 1)),
              LOWER(SUBSTRING(TRIM(city), 2, LEN(TRIM(city))))) AS city_proper
FROM customers;
-- Ye query CONCAT + UPPER + LOWER + TRIM + LEFT + SUBSTRING + LEN sab ek saath use karti hai!


-- Q4. [EN] Use SUBSTRING to split the email into two parts - username and domain.
--     [HI] SUBSTRING ka use karke email ke do hisse nikalo - username aur domain.
SELECT email,
       SUBSTRING(email, 1, CHARINDEX('@', email) - 1)        AS username,
       SUBSTRING(email, CHARINDEX('@', email) + 1, LEN(email)) AS domain
FROM customers;
-- Output (sample): rahul.sharma@gmail.com → rahul.sharma | gmail.com


-- Q5. [EN] How many customers joined each year? Extract the year from customer_code and count.
--     [HI] Har saal kitne customers jude - customer_code se year nikal kar count karo.
SELECT SUBSTRING(customer_code, 5, 4) AS join_year,
       COUNT(*)                        AS total_customers
FROM customers
GROUP BY SUBSTRING(customer_code, 5, 4)
ORDER BY join_year;
-- Output:
--   2021 → 2
--   2022 → 5
--   2023 → 7
--   2024 → 6



/* =====================================================================
   BONUS CHALLENGE  🔥  (saare functions ek saath / all functions together)

   [EN] Build a clean customer report that contains:
     - Full name in proper case (extra spaces removed)
     - Email in lowercase
     - Phone without dashes, with +91 in front
     - City code and joining year (from customer_code)

   [HI] Ek clean customer report banao jisme ho:
     - Proper case full name (extra spaces hata ke)
     - Lowercase email
     - Bina dash ka phone, aage +91
     - City code aur joining year (customer_code se)
   ===================================================================== */
SELECT
    CONCAT(UPPER(LEFT(TRIM(first_name), 1)), LOWER(SUBSTRING(TRIM(first_name), 2, LEN(TRIM(first_name)))),
           ' ', TRIM(last_name))                       AS full_name,
    LOWER(email)                                       AS email,
    CONCAT('+91', REPLACE(phone, '-', ''))             AS phone,
    LEFT(customer_code, 3)                             AS city_code,
    SUBSTRING(customer_code, 5, 4)                     AS join_year
FROM customers;
-- Output (sample): Amit Patel | amit.patel@outlook.com | +919900187654 | BLR | 2022
