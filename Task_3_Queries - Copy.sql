-- ====================================================================
-- Elevate Labs - Data Analyst Internship Assessment
-- Task 3: SQL for Data Analysis
-- ====================================================================

-- Task a: Grouping and Filtering Sales Numbers using HAVING
SELECT 
    category, 
    SUM(total_sales) AS total_revenue,
    AVG(total_sales) AS average_sales
FROM sales_data
GROUP BY category
HAVING SUM(total_sales) > 5000;

-- Task b: Combining Customer and Order Data using INNER and LEFT JOIN
-- INNER JOIN (Only returns customers with active orders)
SELECT 
    c.customer_id, c.customer_name, o.order_id, o.order_date, o.order_amount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- LEFT JOIN (Returns ALL customers, even if they haven't placed an order)
SELECT 
    c.customer_id, c.customer_name, o.order_id, o.order_date, o.order_amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- Task c & d: Nested Subqueries & Isolating Outlier Metrics (MAX)
SELECT 
    order_id, 
    customer_id, 
    order_amount
FROM orders
WHERE order_amount = (
    SELECT MAX(order_amount) 
    FROM orders
);

-- Task e: Constructing a Virtual Reusable Table (SQL VIEW)
CREATE VIEW v_customer_order_summary AS
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders_placed,
    SUM(o.order_amount) AS lifetime_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Querying the newly created view
SELECT * FROM v_customer_order_summary;

-- Task f: Optimizing Data Lookups via Indexing
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_sales_data_category ON sales_data(category);