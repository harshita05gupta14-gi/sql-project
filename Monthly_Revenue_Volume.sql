
-- Create table
CREATE TABLE online_sales (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);

-- Insert sample data
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-01-05', 250.00, 101);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-01-15', 180.00, 102);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-02-10', 320.00, 101);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-02-14', 150.00, 103);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-03-02', 210.00, 104);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-03-18', 450.00, 101);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-03-25', 300.00, 102);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-04-10', 500.00, 105);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-04-15', 120.00, 101);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-04-30', 600.00, 103);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-05-05', 750.00, 102);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-05-15', 200.00, 104);
INSERT INTO online_sales (order_date, amount, product_id) VALUES ('2025-05-22', 400.00, 101);

-- Query monthly revenue & order volume
SELECT 
    STRFTIME('%Y', order_date) AS year,
    STRFTIME('%m', order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY year, month
ORDER BY year, month;
