USE ecommerce_db;

CREATE VIEW v_category_sales_summary AS
SELECT 
    c.category_name,
    COUNT(oi.product_id) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(AVG(pr.rating), 2) AS average_rating
FROM 
    categories c
LEFT JOIN 
    products p ON c.category_id = p.category_id
LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id
LEFT JOIN 
    product_reviews pr ON p.product_id = pr.product_id
GROUP BY 
    c.category_id, c.category_name
ORDER BY 
    total_revenue DESC;
    
    
-- Test the category sales summary view
SELECT * FROM v_category_sales_summary;