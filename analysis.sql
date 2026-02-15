USE retail_analysis;

-- 1. Total Revenue
SELECT SUM(p.price*o.quantity) AS total_revenue
FROM orders o
JOIN products p ON o.product_id=p.product_id;

-- 2. Monthly Revenue Trend
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS month,
SUM(p.price*o.quantity) AS monthly_revenue
FROM orders o
JOIN products p ON o.product_id=p.product_id
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
ORDER BY month;

-- 3. Top Selling Products by Revenue
SELECT p.product_name,
SUM(o.quantity) AS total_quantity_sold,
SUM(p.price*o.quantity) AS total_revenue
FROM orders o
JOIN products p ON o.product_id=p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- 4. Top Customers by Spending
SELECT c.customer_name,
SUM(p.price*o.quantity) AS total_spent
FROM orders o
JOIN products p ON o.product_id=p.product_id
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- 5. Repeat Customers
SELECT c.customer_name,
COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id)>1;

-- 6. Revenue by Region
SELECT c.region,
SUM(p.price*o.quantity) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
JOIN products p ON o.product_id=p.product_id
GROUP BY c.region
ORDER BY total_revenue DESC;

-- 7. Best Selling Product by Quantity
SELECT p.product_name,
SUM(o.quantity) AS total_units_sold
FROM orders o
JOIN products p ON o.product_id=p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC
LIMIT 1;

-- 8. Average Order Value
SELECT AVG(order_total) AS average_order_value
FROM(
SELECT o.order_id,
SUM(p.price*o.quantity) AS order_total
FROM orders o
JOIN products p ON o.product_id=p.product_id
GROUP BY o.order_id
) AS order_summary;
