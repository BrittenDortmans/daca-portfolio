-- How many rows are in the sales table?
SELECT COUNT(*) AS row_count FROM sales;

-- Which columns and data are in the table?
SELECT * FROM sales LIMIT 10;

-- Tallinn store sales
SELECT * FROM sales
WHERE store_location = 'Tallinn'
ORDER BY sale_date DESC
LIMIT 15;

-- 10 largest transactions
SELECT * FROM sales ORDER BY total_price DESC LIMIT 10;

-- 10 smallest transactions (any zero or negative values?)
SELECT * FROM sales ORDER BY total_price ASC LIMIT 10;

-- How many rows are missing customer info?
SELECT COUNT(*) - COUNT(customer_id) AS missing_customer_id
FROM sales;

-- What are the used sales channels?
SELECT DISTINCT channel FROM sales;

-- How many transactions have taken place in what store? (NULL accounts for online purchases.)
SELECT store_location, COUNT(*) AS transaction_count
FROM sales
GROUP BY store_location
ORDER BY transaction_count DESC;

-- Which transactions from the Tallinn store ended up with a total of over 100€?
SELECT * FROM sales
WHERE total_price > 100 AND store_location = 'Tallinn'
ORDER BY total_price DESC;
