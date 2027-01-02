-- MODULE: Product-Level Discount Analysis
USE ecommerce_analysis;

-- Identify products with high discounts and low profit margins
SELECT p.product_id, p.product_name,
    ROUND(SUM(o.net_sales), 2) AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit,
    ROUND(AVG(o.discount_percentage), 2) AS avg_discount_pct,
	ROUND(
        SUM(o.profit) / NULLIF(SUM(o.net_sales), 0) * 100,
        2) AS profit_margin_pct
FROM order_items o
JOIN product p
ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
HAVING AVG(o.discount_percentage) > 0.15
AND SUM(o.profit) / NULLIF(SUM(o.net_sales), 0) < 0.25;


-- Identify loss-making products and examine their discount levels
CREATE TEMPORARY TABLE shortlisted_products AS
SELECT
    product_id
FROM order_items
GROUP BY product_id
HAVING
    AVG(discount_percentage) > 0.15
    AND SUM(profit) / NULLIF(SUM(net_sales), 0) < 0.25;
