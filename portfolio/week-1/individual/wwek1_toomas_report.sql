-- Question:  How many duplicates are there?
SELECT COUNT(*) AS all_rows,
       COUNT(DISTINCT invoice_id) AS invoices,
       COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies
FROM sales;

-- Question: Are there any empty values?
SELECT COUNT(*) AS all_rows,
       COUNT(*) - COUNT(customer_id) AS rows_missing_customer
FROM sales;

-- Question: What are the 10 largest sales?
SELECT sale_id, customer_id, total_price AS sale_amount
FROM sales
ORDER BY total_price DESC
LIMIT 10;

-- Question: How many sales are 0 euros or less?
SELECT COUNT(*) AS rows,
COUNT(DISTINCT invoice_id) AS invoices
FROM sales
WHERE total_price <= '0';

-- Table with the 5 smallest sales with their sale ID (TRY IT YOURSELF TASK).
SELECT sale_id, total_price AS total
FROM sales
ORDER BY total_price
LIMIT 5;

-- Table counting customers from Tartu (TRY IT YOURSELF TASK).
SELECT COUNT(*) AS tartu_customers
FROM customers
WHERE city = 'Tartu';

-- Table counting amount of products, categories and products missing a price (TRY IT YOURSELF TASK).
SELECT COUNT(*) AS products,
       COUNT(distinct category) AS categories,
       COUNT(*) - COUNT(retail_price) AS price_missing
FROM products;
