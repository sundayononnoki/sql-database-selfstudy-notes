-- 02_demo_queries.sql

-- Q1: Show all products
SELECT id, name, category, price_cents FROM products ORDER BY id;

-- Q2: Filter + order + limit
SELECT name, price_cents
FROM products
WHERE category = 'Stationery'
ORDER BY price_cents DESC
LIMIT 2;

-- Q3: Aggregation + group by
SELECT category, COUNT(*) AS product_count, AVG(price_cents) AS avg_price_cents
FROM products
GROUP BY category
ORDER BY product_count DESC;

-- Q4: Join to show order details
SELECT
  o.id AS order_id,
  o.customer_name,
  p.name AS product_name,
  oi.quantity,
  (oi.quantity * p.price_cents) AS line_total_cents
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id
ORDER BY o.id, p.id;
