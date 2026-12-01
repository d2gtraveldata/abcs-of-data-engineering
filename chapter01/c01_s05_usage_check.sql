-- ABCs of Data Engineering · Chapter 1 · Step 5
-- c01_s05_usage_check.sql: check your usage

-- Query 1: usage by day and product
SELECT usage_date,
       billing_origin_product,
       sku_name,
       usage_unit,
       ROUND(SUM(usage_quantity), 4) AS usage_quantity
FROM system.billing.usage
GROUP BY usage_date, billing_origin_product, sku_name, usage_unit
ORDER BY usage_date DESC, usage_quantity DESC;

-- Query 2: total usage per product
SELECT billing_origin_product,
       usage_unit,
       ROUND(SUM(usage_quantity), 4) AS total_usage
FROM system.billing.usage
GROUP BY billing_origin_product, usage_unit
ORDER BY total_usage DESC;
