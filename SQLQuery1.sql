create database qcommerce_analytics;
use qcommerce_analytics;

SELECT name FROM sys.tables;

-- 1. Platform Scorecard (Volume, Revenue, Speed, Delay %, Refund %, Rating)
SELECT 
    platform,
    COUNT(order_id) AS total_orders,
    SUM(order_value_inr) AS total_revenue_inr,
    ROUND(AVG(CAST(order_value_inr AS FLOAT)), 2) AS avg_order_value,
    ROUND(AVG(CAST(delivery_time_minutes AS FLOAT)), 2) AS avg_delivery_mins,
    ROUND(AVG(CAST(is_delayed AS FLOAT)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CAST(is_refund AS FLOAT)) * 100, 2) AS refund_rate_pct,
    ROUND(AVG(CAST(service_rating AS FLOAT)), 2) AS avg_rating
FROM clean_qcommerce_100k
GROUP BY platform
ORDER BY total_revenue_inr DESC;

-- 2. Does Delivery Delay Actually Drive Refunds?
SELECT 
    platform,
    delivery_delay,
    COUNT(*) AS orders,
    ROUND(AVG(CAST(is_refund AS FLOAT)) * 100, 2) AS refund_rate_pct,
    ROUND(AVG(CAST(service_rating AS FLOAT)), 2) AS avg_rating
FROM clean_qcommerce_100k
GROUP BY platform, delivery_delay
ORDER BY platform, delivery_delay;

-- 3. Top Negative Feedback Drivers by Platform
SELECT 
    platform,
    customer_feedback,
    COUNT(*) AS complaint_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY platform), 2) AS pct_of_negatives
FROM clean_qcommerce_100k
WHERE sentiment = 'Negative'
GROUP BY platform, customer_feedback
ORDER BY platform, complaint_count DESC;

-- 4. Delivery Bucket Impact on Ratings & Refunds
SELECT 
    delivery_bucket,
    COUNT(*) AS total_orders,
    ROUND(AVG(CAST(is_refund AS FLOAT)) * 100, 2) AS refund_rate_pct,
    ROUND(AVG(CAST(service_rating AS FLOAT)), 2) AS avg_rating
FROM clean_qcommerce_100k
GROUP BY delivery_bucket
ORDER BY delivery_bucket;