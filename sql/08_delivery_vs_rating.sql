USE OlistAnalytics;

SELECT
    CASE WHEN is_late = 1 THEN 'Late' ELSE 'On time' END AS delivery,
    COUNT(*) AS orders,
    CAST(AVG(1.0 * review_score) AS decimal(4,2)) AS avg_rating,
    CAST(100.0 * SUM(CASE WHEN review_score <= 2 THEN 1 ELSE 0 END)
         / COUNT(*) AS decimal(5,2)) AS bad_review_pct
FROM vw_delivered_orders
WHERE is_late IS NOT NULL
  AND review_score IS NOT NULL
GROUP BY is_late
ORDER BY is_late;