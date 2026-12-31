USE OlistAnalytics;

-- Check 1: orders by status
SELECT order_status, COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

-- Check 2: duplicates, missing and impossible dates
SELECT
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_orders,
    SUM(CASE WHEN order_status = 'delivered'
              AND order_delivered_customer_date IS NULL
             THEN 1 ELSE 0 END) AS delivered_without_date,
    SUM(CASE WHEN order_delivered_customer_date < order_purchase_timestamp
             THEN 1 ELSE 0 END) AS delivered_before_purchase,
    MIN(order_purchase_timestamp) AS first_order,
    MAX(order_purchase_timestamp) AS last_order
FROM orders;

-- Check 3: orders having more than one review
SELECT COUNT(*) AS orders_with_multiple_reviews
FROM (
    SELECT order_id
    FROM order_reviews
    GROUP BY order_id
    HAVING COUNT(*) > 1
) AS x;

-- Check 4: products without a category
SELECT COUNT(*) AS products_without_category
FROM products
WHERE product_category_name IS NULL;