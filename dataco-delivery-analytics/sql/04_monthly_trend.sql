WITH monthly AS (
  SELECT LEFT(order_date, 7) AS month,
         COUNT(DISTINCT order_id) AS orders,
         COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END) AS late_orders
  FROM dataco.orders
  GROUP BY LEFT(order_date, 7)
)
SELECT month, orders,
       ROUND(100.0 * late_orders / orders, 2) AS late_rate_pct
FROM monthly
ORDER BY month;