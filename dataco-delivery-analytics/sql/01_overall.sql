LOAD DATA LOCAL INFILE 'C:/Users/marri/Documents/Codex/2026-12-03/inspect-this-dataset-do-not-clean/outputs/orders_sql.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


SELECT COUNT(DISTINCT order_id) AS orders,
       COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END) AS late_orders,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END)
             / COUNT(DISTINCT order_id), 2) AS late_rate_pct
FROM dataco.orders;

SELECT COUNT(DISTINCT order_id) AS orders,
       COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END) AS late_orders,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END)
             / COUNT(DISTINCT order_id), 2) AS late_rate_pct
FROM dataco.orders;

SELECT shipping_mode,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(AVG(days_scheduled), 2) AS avg_scheduled,
       ROUND(AVG(days_actual), 2) AS avg_actual,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END)
             / COUNT(DISTINCT order_id), 2) AS late_rate_pct
FROM dataco.orders
GROUP BY shipping_mode
ORDER BY late_rate_pct DESC;






SELECT shipping_mode, market,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN is_late = 1 THEN order_id END)
             / COUNT(DISTINCT order_id), 2) AS late_rate_pct
FROM dataco.orders
GROUP BY shipping_mode, market
ORDER BY shipping_mode, late_rate_pct DESC;