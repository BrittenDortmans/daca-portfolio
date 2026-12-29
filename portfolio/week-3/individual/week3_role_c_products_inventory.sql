-- Find products that have never sold:
SELECT p.product_name,
       p.category,
       p.subcategory,
       p.retail_price,
       s.sale_id
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;
-- RESULT: 12 rows (If sale_id is NULL, the product has never been sold.)

-- Count the unsold products:
SELECT COUNT(*) AS unsold_products
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;
-- RESULT: 12

-- Find the best-selling products:
SELECT p.product_name,
       p.category,
       p.subcategory,
       COUNT(s.sale_id) AS times_sold,
       SUM(s.total_price) AS total_revenue
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.category, p.subcategory
ORDER BY total_revenue desc
LIMIT 10;
-- RESULT: 10 of the highest profit products.

-- Analyse by category:
SELECT p.category,
       COUNT(DISTINCT p.product_id) AS products,
       COUNT(s.sale_id) AS sales_count,
       SUM(s.total_price) AS total_revenue
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;
-- RESULT: Footwear is the top category.

-- Combine with inventory, to see which products are in stock:
SELECT p.product_name,
       p.category,
       i.location,
       i.quantity_available,
       i.reorder_point,
       CASE
           WHEN i.quantity_available <= i.reorder_point THEN 'REORDER'
           ELSE 'OK'
       END AS status
FROM products p
LEFT JOIN inventory i ON p.product_id = i.product_id
ORDER BY i.quantity_available ASC;
-- RESULT: There's 10 products with minus available and 7 with zero available. All items in these 100 rows have REORDER status.
