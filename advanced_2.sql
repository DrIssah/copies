USE ecommerce_db;

WITH monthly_product_sales AS (
    SELECT 
        p.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m') AS sale_month,
        SUM(oi.quantity) AS units_sold,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM 
        orders o
    JOIN 
        order_items oi ON o.order_id = oi.order_id
    JOIN 
        products p ON oi.product_id = p.product_id
    GROUP BY 
        p.product_id, p.product_name, sale_month
)
SELECT 
    product_id,
    product_name,
    sale_month,
    units_sold,
    monthly_revenue,
    LAG(monthly_revenue, 1) OVER (PARTITION BY product_id ORDER BY sale_month) AS previous_month_revenue,
    ROUND(
        ((monthly_revenue - LAG(monthly_revenue, 1) OVER (PARTITION BY product_id ORDER BY sale_month)) 
        / LAG(monthly_revenue, 1) OVER (PARTITION BY product_id ORDER BY sale_month)) * 100, 2
    ) AS growth_rate_percent
FROM 
    monthly_product_sales
ORDER BY 
    product_id, sale_month;