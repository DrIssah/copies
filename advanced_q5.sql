USE ecommerce_db;

SELECT 
    s.supplier_id,
    s.supplier_name,
    COUNT(DISTINCT p.product_id) AS number_of_products_supplied,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_sales_revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - ps.cost_price)), 2) AS total_profit,
    RANK() OVER (ORDER BY SUM(oi.quantity * (oi.unit_price - ps.cost_price)) DESC) AS supplier_profit_rank
FROM 
    suppliers s
JOIN 
    product_suppliers ps ON s.supplier_id = ps.supplier_id
JOIN 
    products p ON ps.product_id = p.product_id
JOIN 
    order_items oi ON p.product_id = oi.product_id
GROUP BY 
    s.supplier_id, s.supplier_name
ORDER BY 
    total_profit DESC;