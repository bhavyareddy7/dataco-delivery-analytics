SELECT shipping_mode, market,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END)
             / COUNT(DISTINCT order_id), 2) AS late_rate_pct
FROM dataco.orders
GROUP BY shipping_mode, market
ORDER BY shipping_mode, late_rate_pct DESC;