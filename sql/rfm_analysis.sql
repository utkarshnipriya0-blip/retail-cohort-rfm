-- RFM scoring with CTEs and NTILE window functions
WITH snapshot AS (
    SELECT DATE(MAX(invoice_date), '+1 day') AS snap FROM sales
),
rfm AS (
    SELECT
        customer_id,
        CAST(julianday((SELECT snap FROM snapshot)) - julianday(MAX(invoice_date)) AS INT) AS recency,
        COUNT(DISTINCT invoice) AS frequency,
        ROUND(SUM(revenue), 2) AS monetary
    FROM sales
    GROUP BY customer_id
),
scored AS (
    SELECT *,
        6 - NTILE(5) OVER (ORDER BY recency) AS r,
        NTILE(5) OVER (ORDER BY frequency, customer_id) AS f,
        NTILE(5) OVER (ORDER BY monetary) AS m
    FROM rfm
)
SELECT * FROM scored ORDER BY monetary DESC;
