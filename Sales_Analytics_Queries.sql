-- ************************************************************
-- Project: Retail Business Intelligence & Analytics
-- Focus: Advanced SQL Reporting for Supermarkets
-- ************************************************************

-- 1. Identifying Top Selling Products
SELECT p.product_name, SUM(si.quantity) as total_sold
FROM Products p
JOIN Sale_Items si ON p.product_id = si.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- 2. Daily Revenue Report
SELECT TO_CHAR(sale_date, 'YYYY-MM-DD') as sales_day, 
       SUM(total_amount) as daily_revenue
FROM Sales
GROUP BY TO_CHAR(sale_date, 'YYYY-MM-DD')
ORDER BY sales_day DESC;

-- 3. Stock Value by Category
SELECT c.category_name, 
       SUM(p.stock_quantity * p.purchase_price) as inventory_value
FROM Categories c
JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_name;

-- 4. Low Stock Warning System
SELECT product_name, stock_quantity, min_stock_level
FROM Products
WHERE stock_quantity <= min_stock_level;
