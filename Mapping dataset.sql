USE garden_shop;
SELECT
    'categories' AS table_name,
    COUNT(*) AS row_count
FROM categories

UNION ALL

SELECT
    'customers' AS table_name,
    COUNT(*) AS row_count
FROM customers

UNION ALL

SELECT
    'order_items' AS table_name,
    COUNT(*) AS row_count
FROM order_items

UNION ALL

SELECT
    'orders' AS table_name,
    COUNT(*) AS row_count
FROM orders

UNION ALL

SELECT
    'products' AS table_name,
    COUNT(*) AS row_count
FROM products

UNION ALL

SELECT
    'suppliers' AS table_name,
    COUNT(*) AS row_count
FROM suppliers

ORDER BY row_count DESC, table_name;