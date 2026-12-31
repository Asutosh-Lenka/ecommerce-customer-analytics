USE OlistAnalytics;

SELECT FORMAT(order_purchase_timestamp, 'yyyy-MM') AS order_month,
       COUNT(*) AS orders,
       CAST(SUM(revenue) AS decimal(12,2)) AS revenue,
       CAST(AVG(revenue) AS decimal(10,2)) AS avg_order_value
FROM vw_delivered_orders
GROUP BY FORMAT(order_purchase_timestamp, 'yyyy-MM')
ORDER BY order_month;