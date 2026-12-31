USE OlistAnalytics;
GO
CREATE OR ALTER VIEW vw_delivered_orders AS
WITH items AS (
    SELECT order_id, SUM(price) AS revenue, SUM(freight_value) AS freight
    FROM order_items
    GROUP BY order_id
),
reviews AS (
    SELECT order_id, review_score,
           ROW_NUMBER() OVER (PARTITION BY order_id
               ORDER BY review_creation_date DESC,
                        review_answer_timestamp DESC) AS rn
    FROM order_reviews
)
SELECT o.order_id, c.customer_unique_id, c.customer_state,
       o.order_purchase_timestamp, i.revenue, i.freight, r.review_score,
       CASE WHEN o.order_delivered_customer_date IS NULL THEN NULL
            WHEN CAST(o.order_delivered_customer_date AS date)
               > CAST(o.order_estimated_delivery_date AS date) THEN 1
            ELSE 0 END AS is_late
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN items i ON i.order_id = o.order_id
LEFT JOIN reviews r ON r.order_id = o.order_id AND r.rn = 1
WHERE o.order_status = 'delivered';
GO
SELECT COUNT(*) AS total_rows FROM vw_delivered_orders;