USE ecommerce_db;

SELECT 
    p.product_id,
    p.product_name,
    p.stock_quantity,
    cat.category_name,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_revenue_generated
FROM 
    products p
JOIN 
    categories cat ON p.category_id = cat.category_id
LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id
GROUP BY 
    p.product_id, p.product_name, p.stock_quantity, cat.category_name
HAVING 
    total_revenue_generated > 500 -- "High-value" threshold
    AND p.stock_quantity < 20 -- "Low-stock" threshold
ORDER BY 
    total_revenue_generated DESC;