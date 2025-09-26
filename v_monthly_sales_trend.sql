USE ecommerce_db;

CREATE VIEW v_monthly_sales_trend AS
SELECT 
    YEAR(o.order_date) AS sale_year,
    MONTH(o.order_date) AS sale_month,
    CONCAT(YEAR(o.order_date), '-', LPAD(MONTH(o.order_date), 2, '0')) AS YMONTH,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_sales_value,
    AVG(o.total_amount) AS average_order_value
FROM 
    orders o
GROUP BY 
    sale_year, sale_month, YMONTH
ORDER BY 
    sale_year DESC, sale_month DESC;
    
-- Test the monthly sales trend view
SELECT * FROM v_monthly_sales_trend;