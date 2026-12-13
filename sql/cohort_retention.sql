-- Cohort retention: customers active by months since first purchase
WITH first_purchase AS (
    SELECT customer_id,
           STRFTIME('%Y-%m', MIN(invoice_date)) AS cohort_month
    FROM sales
    GROUP BY customer_id
),
activity AS (
    SELECT DISTINCT s.customer_id,
           f.cohort_month,
           (CAST(STRFTIME('%Y', s.invoice_date) AS INT) - CAST(SUBSTR(f.cohort_month, 1, 4) AS INT)) * 12
           + (CAST(STRFTIME('%m', s.invoice_date) AS INT) - CAST(SUBSTR(f.cohort_month, 6, 2) AS INT)) AS month_index
    FROM sales s
    JOIN first_purchase f ON s.customer_id = f.customer_id
)
SELECT cohort_month, month_index,
       COUNT(DISTINCT customer_id) AS customers
FROM activity
GROUP BY cohort_month, month_index
ORDER BY cohort_month, month_index;
