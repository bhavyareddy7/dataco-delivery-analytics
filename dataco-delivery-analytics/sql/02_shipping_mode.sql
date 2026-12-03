SELECT shipping_mode,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(AVG(days_scheduled), 2) AS avg_scheduled,
       ROUND(AVG(days_actual), 2) AS avg_actual,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END)
             / COUNT(DISTINCT order_id), 2) AS late_rate_pct
FROM dataco.orders
GROUP BY shipping_mode
ORDER BY late_rate_pct DESC;