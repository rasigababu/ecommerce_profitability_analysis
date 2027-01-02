USE ecommerce_analysis;

-- MODULE: Loss Analysis
-- Identify shortlisted products based on high discounts and low margin

WITH shortlisted_products AS (
    SELECT product_id
    FROM order_items
    GROUP BY product_id
    HAVING AVG(discount_percentage) > 0.15
	AND SUM(profit) / NULLIF(SUM(net_sales), 0) < 0.25
)

-- 1. Identify individual loss-making transactions

SELECT
    p.product_id, p.product_name,
    o.order_id, o.net_sales, o.profit,
    ROUND(o.discount_percentage * 100, 2) AS discount_percent
FROM shortlisted_products s
JOIN order_items o ON s.product_id = o.product_id
JOIN product p ON o.product_id = p.product_id
WHERE o.profit < 0
ORDER BY o.discount_percentage DESC;


-- 2. Calculate total loss and number of loss transactions



SELECT COUNT(*) AS loss_records,
    ROUND(SUM(o.profit), 2) AS total_loss
FROM shortlisted_products s
JOIN order_items o ON s.product_id = o.product_id
WHERE o.profit < 0;


-- Analyse loss transactions by discount range

SELECT
    CASE
        WHEN o.discount_percentage <= 0.10 THEN '0-10%'
        WHEN o.discount_percentage <= 0.20 THEN '10-20%'
        WHEN o.discount_percentage <= 0.30 THEN '20-30%'
        ELSE 'Above 30%'
    END AS discount_range,
    COUNT(*) AS loss_transactions,
    ROUND(SUM(o.profit), 2) AS total_loss
FROM shortlisted_products s
JOIN order_items o ON s.product_id = o.product_id
WHERE o.profit < 0
GROUP BY discount_range
ORDER BY MIN(o.discount_percentage);


-- Top 10 products contributing to losses
SELECT
    p.product_id, p.product_name,
    COUNT(*) AS loss_transactions,
    ROUND(SUM(o.profit), 2) AS total_loss,
    ROUND(AVG(o.discount_percentage) * 100, 2) AS avg_discount_percent
FROM shortlisted_products s
JOIN order_items o ON s.product_id = o.product_id
JOIN product p ON o.product_id = p.product_id
WHERE o.profit < 0
GROUP BY p.product_id, p.product_name
ORDER BY total_loss desc
LIMIT 10;
