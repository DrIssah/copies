USE ecommerce_db;

-- 1. Insert into 'customers'
INSERT INTO customers (first_name, last_name, email) VALUES
('Alice', 'Smith', 'alice.smith@email.com'),
('Bob', 'Johnson', 'bob.johnson@email.com'),
('Carol', 'Williams', 'carol.williams@email.com'),
('David', 'Brown', 'david.brown@email.com'),
('Eve', 'Davis', 'eve.davis@email.com');

-- 2. Insert into 'categories'
INSERT INTO categories (category_name, parent_category_id) VALUES
('Electronics', NULL),
('Computers', 1),
('Smartphones', 1),
('Home & Garden', NULL),
('Furniture', 4);

-- 3. Insert into 'suppliers'
INSERT INTO suppliers (supplier_name, contact_email) VALUES
('TechSupply Co.', 'orders@techsupply.com'),
('GadgetWorld Ltd.', 'contact@gadgetworld.com'),
('HomeEssentials Inc.', 'info@homeessentials.com');

-- 4. Insert into 'addresses'
INSERT INTO addresses (customer_id, address_type, street, city, postcode) VALUES
(1, 'Billing', '123 Maple Street', 'London', 'N1 0AA'),
(1, 'Shipping', '123 Maple Street', 'London', 'N1 0AA'),
(2, 'Billing', '456 Oak Avenue', 'Manchester', 'M2 5LE'),
(3, 'Shipping', '789 Pine Road', 'Birmingham', 'B3 8PT'),
(4, 'Billing', '101 Birch Lane', 'Leeds', 'LS1 4DJ');

-- 5. Insert into 'products'
INSERT INTO products (product_name, description, price, stock_quantity, category_id) VALUES
('Laptop Pro', 'High-performance business laptop', 999.99, 15, 2),
('Smartphone X', 'Latest model with advanced camera', 699.99, 30, 3),
('Ergonomic Chair', 'Comfortable office chair', 249.50, 10, 5),
('Wireless Mouse', 'Sleek and responsive mouse', 29.99, 50, 2),
('Desk Lamp', 'Modern LED desk lamp', 45.00, 25, 5);

-- 6. Insert into 'product_suppliers' (Junction Table)
INSERT INTO product_suppliers (product_id, supplier_id, cost_price) VALUES
(1, 1, 750.00), 
(2, 2, 500.00), 
(3, 3, 180.00), 
(4, 1, 15.00),  
(5, 3, 30.00);  

-- 7. Insert into 'orders'
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-15 10:30:00', 1029.98),
(2, '2024-01-20 14:22:00', 699.99),
(3, '2024-02-05 09:15:00', 249.50),
(1, '2024-02-10 16:45:00', 45.00),
(4, '2024-02-25 11:00:00', 74.99);

-- 8. Insert into 'order_items' (Junction Table)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 999.99), 
(1, 4, 1, 29.99), 
(2, 2, 1, 699.99), 
(3, 3, 1, 249.50), 
(4, 5, 1, 45.00), 
(5, 4, 2, 29.99);  

-- 9. Insert into 'payments'
INSERT INTO payments (order_id, amount, payment_method, status) VALUES
(1, 1029.98, 'Credit Card', 'Completed'),
(2, 699.99, 'PayPal', 'Completed'),
(3, 249.50, 'Credit Card', 'Completed'),
(4, 45.00, 'Debit Card', 'Completed'),
(5, 59.98, 'Credit Card', 'Completed');

-- 10. Insert into 'shipments'
INSERT INTO shipments (order_id, tracking_number, status) VALUES
(1, 'TRK123456', 'Delivered'),
(2, 'TRK789012', 'In-Transit'),
(3, 'TRK345678', 'Shipped'),
(4, 'TRK901234', 'Delivered'),
(5, 'TRK567890', 'Processing');

-- 11. Insert into 'product_reviews' (Junction Table)
INSERT INTO product_reviews (customer_id, product_id, rating, comment) VALUES
(1, 1, 5, 'Excellent laptop, very fast!'),
(2, 2, 4, 'Great phone, battery life could be better.'),
(3, 3, 5, 'Very comfortable for long working hours.'),
(1, 4, 3, 'Good mouse, but the scroll wheel is a bit stiff.');

-- 12. Insert into 'wishlists' (Junction Table)
INSERT INTO wishlists (customer_id, product_id, date_added) VALUES
(1, 2, '2024-01-10 12:00:00'), 
(2, 1, '2024-01-18 15:30:00'), 
(4, 3, '2024-02-20 10:00:00'), 
(5, 5, '2024-02-28 14:15:00'); 