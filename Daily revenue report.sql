USE garden_shop;
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m-%d') AS order_daily,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.status = 'shipped'

GROUP BY order_daily

ORDER BY order_daily 
ASC;
