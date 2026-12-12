--Question: How many rows are copies, and how many invoices are real?
SELECT COUNT(*) - COUNT(DISTINCT invoice_id) FROM sales AS duplicates;
--Result: 0 (Previously: 5116)
--What this tells Toomas: There used to be 5116 duplicate rows.

--Question: How many customers have no email?
SELECT COUNT(*) - COUNT(email) FROM customers AS missing_email;
--Result: 380
--What this tells Toomas: There are 380 customers with no known email address.

--Question: How many spellings of city names are there, and how many real cities?
SELECT (SELECT COUNT(DISTINCT city) as different_formats FROM customers),
(SELECT COUNT(DISTINCT INITCAP(TRIM(city))) AS cities FROM customers);
--Result: 54 and 12
--What this tells Toomas: There are 54 different spellings of 12 actual cities.

--Question: How many dates are wrong?
SELECT COUNT(*) FROM sales WHERE sale_date > '2025-02-28' as bad_dates;
--Result: 32 (Previously: 50)
--What this tells Toomas: There used to be 50 incorrect dates, which reduced to 32, after the duplicates were removed from the database.
