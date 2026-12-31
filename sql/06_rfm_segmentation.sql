USE OlistAnalytics;
GO
CREATE OR ALTER VIEW vw_rfm AS
WITH base AS (
    SELECT customer_unique_id,
           DATEDIFF(day, MAX(order_purchase_timestamp),
               (SELECT DATEADD(day, 1, MAX(order_purchase_timestamp))
                FROM vw_delivered_orders)) AS recency_days,
           COUNT(*) AS frequency,
           SUM(revenue) AS monetary
    FROM vw_delivered_orders
    GROUP BY customer_unique_id
),
scores AS (
    SELECT *,
        NTILE(5) OVER (ORDER BY recency_days DESC, customer_unique_id) AS r_score,
        NTILE(5) OVER (ORDER BY monetary, customer_unique_id) AS m_score
    FROM base
)
SELECT *,
    CASE
        WHEN frequency > 1 AND r_score >= 4 THEN 'Repeat - Recent'
        WHEN frequency > 1 THEN 'Repeat - Inactive'
        WHEN r_score >= 4 AND m_score >= 4 THEN 'New - High Value'
        WHEN r_score >= 4 THEN 'New - Low/Mid Value'
        WHEN m_score >= 4 THEN 'Older - High Value'
        ELSE 'Older - Low/Mid Value'
    END AS segment
FROM scores;
GO
SELECT segment,
       COUNT(*) AS customers,
       CAST(SUM(monetary) AS decimal(12,2)) AS revenue,
       CAST(AVG(monetary) AS decimal(10,2)) AS avg_spend,
       AVG(recency_days) AS avg_recency_days
FROM vw_rfm
GROUP BY segment
ORDER BY revenue DESC;