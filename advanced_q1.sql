USE ecommerce_db;

SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    CASE 
        WHEN SUM(o.total_amount) > 1000 THEN 'VIP'
        WHEN SUM(o.total_amount) BETWEEN 500 AND 1000 THEN 'Loyal'
        ELSE 'Standard'
    END AS customer_segment,
    ROUND(SUM(o.total_amount) / COUNT(o.order_id), 2) AS avg_order_value
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, customer_name
HAVING 
    total_orders >= 1
ORDER BY 
    total_spent DESC;