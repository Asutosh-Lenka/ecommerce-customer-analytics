USE OlistAnalytics;

WITH order_months AS (
    SELECT customer_unique_id,
           DATEFROMPARTS(YEAR(order_purchase_timestamp),
                         MONTH(order_purchase_timestamp), 1) AS order_month
    FROM vw_delivered_orders
),
first_month AS (
    SELECT customer_unique_id, MIN(order_month) AS cohort_month
    FROM order_months
    GROUP BY customer_unique_id
),
activity AS (
    SELECT DISTINCT f.customer_unique_id, f.cohort_month,
           DATEDIFF(month, f.cohort_month, o.order_month) AS month_no
    FROM first_month f
    JOIN order_months o ON o.customer_unique_id = f.customer_unique_id
)
SELECT FORMAT(cohort_month, 'yyyy-MM') AS cohort,
       SUM(CASE WHEN month_no = 0 THEN 1 ELSE 0 END) AS customers,
       CASE WHEN DATEADD(month, 1, cohort_month) <= '2018-08-01' THEN
            CAST(100.0 * SUM(CASE WHEN month_no = 1 THEN 1 ELSE 0 END)
            / SUM(CASE WHEN month_no = 0 THEN 1 ELSE 0 END) AS decimal(5,2)) END AS m1,
       CASE WHEN DATEADD(month, 2, cohort_month) <= '2018-08-01' THEN
            CAST(100.0 * SUM(CASE WHEN month_no = 2 THEN 1 ELSE 0 END)
            / SUM(CASE WHEN month_no = 0 THEN 1 ELSE 0 END) AS decimal(5,2)) END AS m2,
       CASE WHEN DATEADD(month, 3, cohort_month) <= '2018-08-01' THEN
            CAST(100.0 * SUM(CASE WHEN month_no = 3 THEN 1 ELSE 0 END)
            / SUM(CASE WHEN month_no = 0 THEN 1 ELSE 0 END) AS decimal(5,2)) END AS m3,
       CASE WHEN DATEADD(month, 6, cohort_month) <= '2018-08-01' THEN
            CAST(100.0 * SUM(CASE WHEN month_no = 6 THEN 1 ELSE 0 END)
            / SUM(CASE WHEN month_no = 0 THEN 1 ELSE 0 END) AS decimal(5,2)) END AS m6
FROM activity
WHERE cohort_month >= '2017-01-01'
GROUP BY cohort_month
ORDER BY cohort_month;