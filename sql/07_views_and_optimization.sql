-- Project: Global Food Delivery Market Analysis
-- File: 07_views_and_optimization.sql
-- Description: Database views and performance optimization
-- Database: PostgreSQL 18

SELECT current_database();

-- View 1: Master analytical order details

CREATE OR REPLACE VIEW vw_order_details AS

SELECT
    o.order_id,

    c.city_name,
    cu.cuisine_name,
    oc.channel_name,
    pt.tier_name,
    w.weather_name,

    f.order_value_usd,
    f.discount_applied_usd,
    f.delivery_fee_usd,

    f.order_value_usd
        - f.discount_applied_usd
        + f.delivery_fee_usd
        AS net_customer_payment,

    ROUND(
        f.discount_applied_usd /
        NULLIF(f.order_value_usd, 0) * 100,
        2
    ) AS discount_percentage,

    f.estimated_restaurant_net_margin_usd,

    d.delivery_distance_km,
    d.estimated_prep_time_min,
    d.actual_delivery_time_min,

    d.estimated_prep_time_min
        + d.actual_delivery_time_min
        AS total_fulfillment_time_min,

    d.is_peak_hour,
    d.logistics_friction_index,

    cf.customer_rating,
    cf.primary_satisfaction_driver,

    CASE
        WHEN cf.customer_rating = 5
            THEN 'Delighted'
        WHEN cf.customer_rating >= 4
            THEN 'Satisfied'
        WHEN cf.customer_rating >= 3
            THEN 'Neutral'
        ELSE 'Dissatisfied'
    END AS satisfaction_category

FROM orders AS o

INNER JOIN cities AS c
    ON o.city_id = c.city_id

INNER JOIN cuisines AS cu
    ON o.cuisine_id = cu.cuisine_id

INNER JOIN order_channels AS oc
    ON o.channel_id = oc.channel_id

INNER JOIN price_tiers AS pt
    ON o.price_tier_id = pt.price_tier_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

INNER JOIN delivery_operations AS d
    ON o.order_id = d.order_id

INNER JOIN weather_conditions AS w
    ON d.weather_id = w.weather_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id;

-- Preview the master analytical view

SELECT *
FROM vw_order_details
LIMIT 10;

-- Verify view record count

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders
FROM vw_order_details;

-- Verify financial consistency of the view

SELECT
    COUNT(*) AS total_orders,

    ROUND(
        SUM(order_value_usd), 2
    ) AS gross_order_value,

    ROUND(
        SUM(net_customer_payment), 2
    ) AS total_customer_payment,

    ROUND(
        SUM(estimated_restaurant_net_margin_usd), 2
    ) AS total_estimated_margin,

    ROUND(
        AVG(customer_rating), 2
    ) AS average_rating

FROM vw_order_details;

-- Verify created database views

SELECT table_name
FROM information_schema.views
WHERE table_schema = 'public'
ORDER BY table_name;

-- View 2: City performance summary

CREATE OR REPLACE VIEW vw_city_performance AS

SELECT
    city_name,

    COUNT(*) AS total_orders,

    ROUND(SUM(order_value_usd), 2)
        AS gross_order_value,

    ROUND(AVG(order_value_usd), 2)
        AS average_order_value,

    ROUND(SUM(net_customer_payment), 2)
        AS total_customer_payment,

    ROUND(SUM(estimated_restaurant_net_margin_usd), 2)
        AS total_estimated_margin,

    ROUND(AVG(estimated_restaurant_net_margin_usd), 2)
        AS average_estimated_margin,

    ROUND(AVG(customer_rating), 2)
        AS average_rating,

    ROUND(
        COUNT(*) FILTER (
            WHERE customer_rating < 3
        ) * 100.0 / COUNT(*),
        2
    ) AS dissatisfaction_percentage

FROM vw_order_details

GROUP BY city_name;

-- Verify city performance view

SELECT *
FROM vw_city_performance
ORDER BY total_estimated_margin DESC;

SELECT *
FROM vw_city_performance;

-- View 3: Delivery performance details

CREATE OR REPLACE VIEW vw_delivery_performance AS

SELECT
    order_id,
    city_name,
    cuisine_name,
    weather_name,
    is_peak_hour,

    delivery_distance_km,
    estimated_prep_time_min,
    actual_delivery_time_min,
    total_fulfillment_time_min,

    ROUND(
        delivery_distance_km * 60 /
        NULLIF(actual_delivery_time_min, 0),
        2
    ) AS delivery_speed_kmh,

    logistics_friction_index,
    customer_rating,
    satisfaction_category,
    estimated_restaurant_net_margin_usd,

    CASE
        WHEN actual_delivery_time_min <= 15
            THEN 'Fast Delivery'

        WHEN actual_delivery_time_min <= 30
            THEN 'Standard Delivery'

        WHEN actual_delivery_time_min <= 45
            THEN 'Slow Delivery'

        ELSE 'Very Slow Delivery'
    END AS delivery_category

FROM vw_order_details

WHERE channel_name = 'Online Delivery App';

-- Verify delivery view record count

SELECT
    COUNT(*) AS total_delivery_orders,
    COUNT(DISTINCT order_id) AS unique_delivery_orders
FROM vw_delivery_performance;

-- Analyze delivery categories using the view

SELECT
    delivery_category,

    COUNT(*) AS total_orders,

    ROUND(AVG(actual_delivery_time_min), 2)
        AS average_delivery_time,

    ROUND(AVG(customer_rating), 2)
        AS average_rating

FROM vw_delivery_performance

GROUP BY delivery_category

ORDER BY average_delivery_time;

-- View 4: Financial performance details

CREATE OR REPLACE VIEW vw_financial_performance AS

SELECT
    order_id,
    city_name,
    cuisine_name,
    channel_name,
    tier_name,

    order_value_usd,
    discount_applied_usd,
    discount_percentage,
    delivery_fee_usd,
    net_customer_payment,
    estimated_restaurant_net_margin_usd,

    ROUND(
        estimated_restaurant_net_margin_usd /
        NULLIF(order_value_usd, 0) * 100,
        2
    ) AS estimated_margin_percentage,

    CASE
        WHEN estimated_restaurant_net_margin_usd < 0
            THEN 'Negative Margin'

        WHEN estimated_restaurant_net_margin_usd = 0
            THEN 'Break-Even'

        ELSE 'Positive Margin'
    END AS profitability_status

FROM vw_order_details;

-- Verify financial performance categories

SELECT
    profitability_status,

    COUNT(*) AS total_orders,

    ROUND(
        SUM(estimated_restaurant_net_margin_usd),
        2
    ) AS total_estimated_margin

FROM vw_financial_performance

GROUP BY profitability_status

ORDER BY total_orders DESC;

-- Verify all analytical views

SELECT table_name
FROM information_schema.views
WHERE table_schema = 'public'
ORDER BY table_name;

-- Section 9.8: Indexes and Query Performance Optimization

-- Check existing database indexes

SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;

-- Analyze query performance before index creation

EXPLAIN (ANALYZE, BUFFERS)

SELECT
    order_id,
    order_value_usd,
    estimated_restaurant_net_margin_usd

FROM order_financials

WHERE order_value_usd >= 100;

-- Create indexes for foreign keys and analytical queries

CREATE INDEX IF NOT EXISTS idx_orders_city
ON orders (city_id);

CREATE INDEX IF NOT EXISTS idx_orders_cuisine
ON orders (cuisine_id);

CREATE INDEX IF NOT EXISTS idx_orders_channel
ON orders (channel_id);

CREATE INDEX IF NOT EXISTS idx_orders_price_tier
ON orders (price_tier_id);

CREATE INDEX IF NOT EXISTS idx_delivery_weather
ON delivery_operations (weather_id);

CREATE INDEX IF NOT EXISTS idx_financials_order_value
ON order_financials (order_value_usd);

CREATE INDEX IF NOT EXISTS idx_feedback_rating
ON customer_feedback (customer_rating);

-- Update table statistics for the query planner

ANALYZE orders;
ANALYZE order_financials;
ANALYZE delivery_operations;
ANALYZE customer_feedback;

-- Analyze query performance after index creation

EXPLAIN (ANALYZE, BUFFERS)

SELECT
    order_id,
    order_value_usd,
    estimated_restaurant_net_margin_usd

FROM order_financials

WHERE order_value_usd >= 100;

-- Verify newly created indexes

SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
    AND LEFT(indexname, 4) = 'idx_'
ORDER BY tablename, indexname;

-- Query Optimization Results
--
-- Before index creation:
-- Scan type: Sequential Scan
-- Execution time: 0.444 ms
-- Planning time: 0.093 ms
-- Estimated total cost: 174.00
-- Returned rows: 297
--
-- After index creation:
-- Scan type: Bitmap Index Scan and Bitmap Heap Scan
-- Execution time: 0.233 ms
-- Planning time: 19.801 ms
-- Estimated total cost: 84.26
-- Returned rows: 297
--
-- Execution time reduction: 47.52%
-- Execution speed improvement: 1.91x
--
-- Conclusion:
-- PostgreSQL successfully utilized the newly created
--  index to retrieve high-value orders.
-- Execution time decreased in the observed test,
--  while planning time increased.
-- Repeated measurements are required to confirm
--  consistent overall performance improvement.