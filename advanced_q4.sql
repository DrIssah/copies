USE ecommerce_db;
SELECT 
    p.product_name,
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    affinity.count_of_repurchases
FROM 
    products p
CROSS JOIN 
    customers c
JOIN 
    (
        SELECT 
            oi.product_id,
            o.customer_id,
            COUNT(*) AS count_of_repurchases
        FROM 
            order_items oi
        JOIN 
            orders o ON oi.order_id = o.order_id
        GROUP BY 
            oi.product_id, o.customer_id
        HAVING 
            COUNT(*) > 1
    ) AS affinity ON p.product_id = affinity.product_id AND c.customer_id = affinity.customer_id
ORDER BY 
    p.product_name, count_of_repurchases DESC;