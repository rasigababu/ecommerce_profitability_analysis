-- MODULE: Loss Analysis & Data Validation

USE ecommerce_analysis;
-- total loss-making records and loss amount

SELECT COUNT(*) AS total_loss_records
FROM orders
WHERE profit < 0;

SELECT ROUND(SUM(profit), 2) AS total_loss
FROM orders
WHERE profit < 0;


-- average discount on loss-making records

SELECT ROUND(AVG(discount_percentage) * 100, 2) AS avg_discount_percent
FROM orders
WHERE profit < 0;


-- loss-making orders across different discount ranges

SELECT
CASE
        WHEN discount_percentage = 0 THEN '0%'
        WHEN discount_percentage <= 0.10 THEN '1-10%'
        WHEN discount_percentage <= 0.20 THEN '10-20%'
        WHEN discount_percentage <= 0.30 THEN '20-30%'
        ELSE 'Above 30%'
    END AS discount_range,
	COUNT(*) AS loss_records,
    ROUND(SUM(profit), 2) AS total_loss,
    ROUND(AVG(discount_percentage) * 100, 2) AS avg_discount_percent
FROM orders
WHERE profit < 0
GROUP BY discount_range;