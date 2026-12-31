USE OlistAnalytics;

SELECT customer_state,
       COUNT(*) AS delivered_orders,
       SUM(is_late) AS late_orders,
       CAST(100.0 * SUM(is_late) / COUNT(*) AS decimal(5,2)) AS late_pct,
       CAST(100.0 * SUM(is_late) / SUM(SUM(is_late)) OVER ()
            AS decimal(5,2)) AS share_of_all_late_pct,
       CAST(AVG(1.0 * review_score) AS decimal(4,2)) AS avg_rating
FROM vw_delivered_orders
WHERE is_late IS NOT NULL
GROUP BY customer_state
HAVING COUNT(*) >= 300
ORDER BY late_orders DESC;