USE ecommerce_db;

-- Detailed Customer Purchase History Report
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_id,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    cat.category_name,
    s.supplier_name,
    py.status AS payment_status,
    sh.status AS shipment_status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN categories cat ON p.category_id = cat.category_id
JOIN product_suppliers ps ON p.product_id = ps.product_id
JOIN suppliers s ON ps.supplier_id = s.supplier_id
LEFT JOIN payments py ON o.order_id = py.order_id
LEFT JOIN shipments sh ON o.order_id = sh.order_id
WHERE c.customer_id = 1
ORDER BY o.order_date DESC, o.order_id DESC;




-- Add composite index for customer orders retrieval
CREATE INDEX idx_orders_customer_date ON orders(customer_id, order_date DESC);

-- Add index on order_items for faster order-product joins
CREATE INDEX idx_order_items_order_product ON order_items(order_id, product_id);

-- Add index on product category for category-based filtering
CREATE INDEX idx_products_category ON products(category_id);

-- Ensure foreign keys are indexed (they often are automatically, but verifying helps)
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_product_suppliers_product ON product_suppliers(product_id);
CREATE INDEX idx_product_suppliers_supplier ON product_suppliers(supplier_id);



-- Optimized: Reduced JOIN complexity and used EXISTS for supplier relationship
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_id,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    cat.category_name,
    (SELECT supplier_name FROM suppliers s 
     JOIN product_suppliers ps ON s.supplier_id = ps.supplier_id 
     WHERE ps.product_id = p.product_id LIMIT 1) AS primary_supplier,
    py.status AS payment_status,
    sh.status AS shipment_status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN payments py ON o.order_id = py.order_id
LEFT JOIN shipments sh ON o.order_id = sh.order_id
WHERE c.customer_id = 1
ORDER BY o.order_date DESC, o.order_id DESC;