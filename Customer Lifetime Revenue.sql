USE garden_shop;
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS lifetime_revenue

FROM customers c

INNER JOIN orders o
    ON c.customer_id = o.customer_id

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.status = 'shipped'

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name

HAVING SUM(oi.quantity * oi.unit_price) >= 75

ORDER BY lifetime_revenue DESC, customer_name ASC;
