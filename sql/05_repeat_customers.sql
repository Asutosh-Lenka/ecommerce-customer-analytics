USE OlistAnalytics;

WITH customer_orders AS (
    SELECT customer_unique_id,
           COUNT(*) AS orders,
           COUNT(DISTINCT CAST(order_purchase_timestamp AS date)) AS purchase_days,
           SUM(revenue) AS revenue
    FROM vw_delivered_orders
    GROUP BY customer_unique_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    CAST(100.0 * SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END)
         / COUNT(*) AS decimal(5,2)) AS repeat_rate_pct,
    SUM(CASE WHEN purchase_days > 1 THEN 1 ELSE 0 END) AS returned_another_day,
    CAST(100.0 * SUM(CASE WHEN orders > 1 THEN revenue ELSE 0 END)
         / SUM(revenue) AS decimal(5,2)) AS repeat_revenue_pct
FROM customer_orders;