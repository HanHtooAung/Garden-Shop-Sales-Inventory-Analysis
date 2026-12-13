USE garden_shop;
SELECT
    p.product_name,
    c.category_name,
    p.quantity_on_hand,
    p.reorder_level,
    (p.reorder_level - p.quantity_on_hand) AS units_short

FROM products p

INNER JOIN categories c
    ON p.category_id = c.category_id

WHERE p.discontinued = FALSE
    AND p.quantity_on_hand < p.reorder_level

ORDER BY units_short DESC, p.product_name;