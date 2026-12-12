-- Step 1. Create a test copy:
CREATE TABLE customers_test AS SELECT * FROM customers;
SELECT COUNT(*) AS row_count FROM customers_test;
-- There are 3150 rows.

-- Step 2. Find duplicate emails:
SELECT COUNT(email) - COUNT(DISTINCT email) AS duplicate_emails
FROM customers_test
WHERE email IS NOT NULL;
-- 130 duplicate emails in total.
SELECT email, COUNT(*) AS copy_count
FROM customers_test
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1
ORDER BY copy_count DESC
LIMIT 150;
-- A more accurate showcase of which emails are duplicated how many times.

-- Step 3. Find missing names:
SELECT
    COUNT(*) FILTER (WHERE first_name IS NULL OR first_name = '') AS null_first_name,
    COUNT(*) FILTER (WHERE last_name IS NULL OR last_name = '') AS null_last_name
FROM customers_test;
-- 0 missing first names, 0 missing last names.

-- Step 4. Check the spellings of city names and their inconsistencies:
SELECT city AS original, LENGTH(city) AS city_length, COUNT(*) AS customers
FROM customers
GROUP BY city
ORDER BY LOWER(TRIM(city)), city_length;
-- 54 different spellings for a total of 12 cities.

-- Step 5. Check for missing phone numbers and emails:
SELECT
    COUNT(*) FILTER (WHERE phone IS NULL OR phone = '') AS null_phone,
    COUNT(*) FILTER (WHERE email IS NULL OR email = '') AS null_email
FROM customers_test;
-- 0 NULL phone, 380 NULL email.

--Hint for the most pressing issue:
SELECT city, COUNT(*) FROM customers_test
GROUP BY city HAVING COUNT(*) > 1;

--CLEANING THE TEST TABLE:
-- Replace NULL names
UPDATE customers_test
SET first_name = 'Unknown'
WHERE first_name IS NULL OR first_name = '';

-- Standardise city names using INITCAP + TRIM
UPDATE customers_test
SET city = INITCAP(TRIM(city))
WHERE city != INITCAP(TRIM(city));

-- Standardise emails to lower case
UPDATE customers_test
SET email = LOWER(TRIM(email))
WHERE email != LOWER(TRIM(email));

-- Check the result
SELECT city, COUNT(*) AS count
FROM customers_test
GROUP BY city ORDER BY city;

-- Example: standardise phone numbers
SELECT phone,
    CASE
        WHEN phone LIKE '+372%' THEN phone
        WHEN phone LIKE '372%' THEN '+' || phone
        WHEN LENGTH(phone) = 7 THEN '+372' || phone
        ELSE phone
    END AS standard_phone
FROM customers_test
WHERE phone IS NOT NULL
LIMIT 10;
