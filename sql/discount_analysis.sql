use ecommerce_analysis;
-- MODULE: Discount Analysis

SELECT *
FROM order_items
LIMIT 5;


-- Overall sales and profitability
SELECT
    ROUND(SUM(net_sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(discount_amount), 2) AS total_discount,
    ROUND(AVG(discount_percentage), 2) AS avg_discount,
    ROUND(SUM(profit) / SUM(net_sales) * 100, 2) AS profit_margin_percent
FROM order_items;


-- 3. Profitability of orders without discounts
SELECT
    ROUND(SUM(net_sales), 2) AS no_discount_sales,
    ROUND(SUM(profit), 2) AS no_discount_profit,
    COUNT(order_id) AS no_discount_orders,
    ROUND(SUM(profit) / SUM(net_sales) * 100, 2) AS profit_margin_percent,
    ROUND(SUM(profit) / COUNT(order_id), 2) AS avg_profit_per_order
FROM order_items
WHERE discount_amount = 0;


-- 4. Profitability of orders with discounts
SELECT
    ROUND(SUM(net_sales), 2) AS discount_sales,
    ROUND(SUM(profit), 2) AS discount_profit,
    COUNT(order_id) AS discount_order_records,
    ROUND(SUM(profit) / SUM(net_sales) * 100, 2) AS profit_margin_pct,
    ROUND(SUM(profit) / COUNT(order_id), 2) AS avg_profit_per_record
FROM order_items
WHERE discount_amount != 0;


-- 5. Profitability across discount ranges
SELECT
    CASE
        WHEN discount_percentage = 0 THEN '0%'
        WHEN discount_percentage <= 0.10 THEN '1-10%'
        WHEN discount_percentage <= 0.20 THEN '10-20%'
        WHEN discount_percentage <= 0.30 THEN '20-30%'
        ELSE 'Above 30%'
    END AS discount_range,
    ROUND(SUM(net_sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(net_sales) * 100, 2) AS profit_margin_percent
FROM order_items
GROUP BY discount_range
ORDER BY min(discount_percentage);