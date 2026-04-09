-- ============================================
-- MAKEUP DATABASE - PRACTICE QUERIES
-- ============================================

-- Query 1: Get all customers with their email and phone
SELECT CONCAT(first_name, ' ', last_name) AS full_name, email, phone
FROM customers;

-- ============================================

-- Query 2: Get all products with their brand names and prices
SELECT products.name, brands.name, price
FROM products
JOIN brands ON products.brand_id = brands.brand_id
ORDER BY price;

-- ============================================

-- Query 3: Get orders with customer names and total amount
SELECT CONCAT(first_name, ' ', last_name) AS full_name, orders.total_amount
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
ORDER BY full_name ASC;

-- ============================================

-- Query 4: Get products by category with product name, category, and price
SELECT products.name, categories.name AS category_name, price
FROM products
JOIN categories ON products.category_id = categories.category_id
ORDER BY categories.name, price ASC;

-- ============================================

-- Query 5: Get top 5 most expensive products
SELECT products.name, brands.name, price
FROM products
JOIN brands ON products.brand_id = brands.brand_id
ORDER BY price DESC
LIMIT 5;

-- ============================================

-- Query 6: Get top 10 bestselling products by total quantity sold
SELECT SUM(quantity) AS total_quantity_sold, products.name, brands.name
FROM order_items
JOIN products ON order_items.product_id = products.product_id
JOIN brands ON products.brand_id = brands.brand_id
GROUP BY products.name, brands.name
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- ============================================

-- Query 7: Get all customer reviews with product name, customer name, rating, and comment
SELECT products.name, CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name, reviews.comment, reviews.rating
FROM reviews
JOIN products ON reviews.product_id = products.product_id
JOIN customers ON reviews.customer_id = customers.customer_id
ORDER BY rating DESC;

-- ============================================

-- Query 8: Get products with low inventory (stock < 20)
SELECT stock_quantity, products.name, categories.name
FROM inventory
JOIN products ON inventory.product_id = products.product_id
JOIN categories ON products.category_id = categories.category_id
WHERE stock_quantity < 20;

-- ============================================

-- Query 9: Get customers who made 2 or more orders
SELECT COUNT(orders.customer_id) AS order_count, CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
GROUP BY CONCAT(customers.first_name, ' ', customers.last_name)
HAVING COUNT(orders.customer_id) >= 2
ORDER BY order_count DESC;

-- ============================================

-- Query 10: Get average product price by category
SELECT AVG(price) AS average_price, categories.name
FROM products
JOIN categories ON products.category_id = categories.category_id
GROUP BY categories.name
ORDER BY categories.name ASC;

-- ============================================
