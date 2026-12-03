WITH region_rates AS (
  SELECT order_region,
         COUNT(DISTINCT order_id) AS orders,
         100.0 * COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END)
               / COUNT(DISTINCT order_id) AS late_rate_pct
  FROM dataco.orders
  GROUP BY order_region
)
SELECT order_region, orders,
       ROUND(late_rate_pct, 2) AS late_rate_pct,
       RANK() OVER (ORDER BY late_rate_pct DESC) AS late_rank
FROM region_rates;