-- Question: Who is the main target group for Anna’s campaign (city and category)?
SELECT c.customer_id AS ID,
       	 c.first_name || ' ' || c.last_name AS customer_name,
       	 p.category AS category,
       	 COUNT(*) as sales_count,
       	 SUM(s.total_price) AS total_sales
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, p.category
ORDER BY total_sales DESC, ID, category
LIMIT 20;
-- Conclusion: Tiina Pärn (ID:3618) from Tartu is the customer who has spent the most money, and has bought 21 items belonging to the 'footwear' category, spending a total of 10940.40€.

-- Question: How many customers have never bought (by city)?
SELECT c.city as city,
              COUNT(*) AS never_bought
 FROM customers c
 LEFT JOIN sales s ON s.customer_id = c.customer_id
 WHERE s.sale_id IS NULL
 GROUP BY c.city
 ORDER BY never_bought DESC;
-- Conclusion: Tallinn has the most customers who have never bought at 231.

-- Question: Which unsold products could be removed from the catalogue, and why?
SELECT p.product_id AS ID,
      		 p.product_name AS product_name,
       	 COUNT(s.quantity) AS times_sold
 FROM products p
 LEFT JOIN sales s ON s.product_id = p.product_id
 WHERE s.quantity IS NULL
 GROUP BY p.product_id, p.product_name, s.quantity
 ORDER BY times_sold
 LIMIT 20;
-- Conclusion: There are a total of 12 unsold products.

-- DIY TASK 1: How many sales were made to customers in Tartu?
SELECT COUNT(*) as tartu_sales
FROM sales AS s
INNER JOIN customers c ON s.customer_id = c.customer_id
WHERE c.city = 'Tartu';
-- Total: 1764

-- DIY TASK 2: Count the customers who never bought, whose email is not empty:
SELECT COUNT(*) AS never_bought_with_email
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
  AND c.email IS NOT NULL;
-- Total: 520

-- DIY TASK 3: How many footwear sales are there among customers in Pärnu?
SELECT COUNT(*) AS rows
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
WHERE c.city = 'Pärnu'
  AND p.category = 'jalanõusid';
-- Total: 243 rows
