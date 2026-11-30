
CREATE TABLE raw_food_delivery (
    order_id TEXT,
    metro_city TEXT,
    cuisine_category TEXT,
    order_channel TEXT,
    order_value_usd NUMERIC(10, 2),
    discount_applied_usd NUMERIC(10, 2),
    delivery_distance_km NUMERIC(10, 2),
    estimated_prep_time_min INTEGER,
    actual_delivery_time_min NUMERIC(10, 2),
    delivery_fee_usd NUMERIC(10, 2),
    customer_rating NUMERIC(3, 2),
    restaurant_price_tier TEXT,
    is_peak_hour BOOLEAN,
    weather_condition TEXT,
    net_effective_order_price NUMERIC(10, 2),
    discount_percentage NUMERIC(8, 4),
    delivery_speed_km_per_hr NUMERIC(10, 2),
    total_fulfillment_time_min NUMERIC(10, 2),
    delivery_fee_ratio NUMERIC(8, 4),
    customer_spending_tier TEXT,
    logistics_friction_index NUMERIC(10, 4),
    estimated_restaurant_net_margin_usd NUMERIC(10, 2),
    customer_satisfaction_tier TEXT,
    primary_satisfaction_driver TEXT,
    cot_market_dynamics_rationale TEXT,
    confidence_score NUMERIC(8, 4)
);

SELECT *
FROM raw_food_delivery
LIMIT 10;

SELECT COUNT(*) AS total_rows
FROM raw_food_delivery;

SELECT *
FROM raw_food_delivery
LIMIT 10;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE metro_city IS NULL) AS missing_city,
    COUNT(*) FILTER (WHERE cuisine_category IS NULL) AS missing_cuisine,
    COUNT(*) FILTER (WHERE order_channel IS NULL) AS missing_channel,
    COUNT(*) FILTER (WHERE order_value_usd IS NULL) AS missing_order_value,
    COUNT(*) FILTER (WHERE customer_rating IS NULL) AS missing_rating,
    COUNT(*) FILTER (WHERE weather_condition IS NULL) AS missing_weather
FROM raw_food_delivery;

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM raw_food_delivery
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(DISTINCT metro_city) AS unique_cities,
    COUNT(DISTINCT cuisine_category) AS unique_cuisines,
    COUNT(DISTINCT order_channel) AS unique_channels,
    COUNT(DISTINCT weather_condition) AS unique_weather_conditions
FROM raw_food_delivery;

SELECT
    MIN(order_value_usd) AS min_order_value,
    MAX(order_value_usd) AS max_order_value,
    MIN(customer_rating) AS min_rating,
    MAX(customer_rating) AS max_rating,
    MIN(delivery_distance_km) AS min_distance,
    MAX(delivery_distance_km) AS max_distance,
    MIN(actual_delivery_time_min) AS min_delivery_time,
    MAX(actual_delivery_time_min) AS max_delivery_time
FROM raw_food_delivery;

-- Check for invalid numerical values

SELECT
    COUNT(*) FILTER (
        WHERE order_value_usd <= 0
    ) AS invalid_order_value,

    COUNT(*) FILTER (
        WHERE discount_applied_usd < 0
    ) AS negative_discount,

    COUNT(*) FILTER (
        WHERE discount_applied_usd > order_value_usd
    ) AS excessive_discount,

    COUNT(*) FILTER (
        WHERE delivery_fee_usd < 0
    ) AS negative_delivery_fee,

    COUNT(*) FILTER (
        WHERE customer_rating NOT BETWEEN 1 AND 5
    ) AS invalid_rating,

    COUNT(*) FILTER (
        WHERE delivery_distance_km < 0
    ) AS negative_distance,

    COUNT(*) FILTER (
        WHERE actual_delivery_time_min < 0
    ) AS negative_delivery_time,

    COUNT(*) FILTER (
        WHERE estimated_prep_time_min <= 0
    ) AS invalid_prep_time

FROM raw_food_delivery;

-- Validate final order price calculation

SELECT
    order_id,
    order_value_usd,
    discount_applied_usd,
    delivery_fee_usd,
    net_effective_order_price,

    order_value_usd - discount_applied_usd
        + delivery_fee_usd AS calculated_price

FROM raw_food_delivery

WHERE ABS(
    net_effective_order_price -
    (order_value_usd - discount_applied_usd
        + delivery_fee_usd)
) > 0.02;

-- Validate total fulfillment time

SELECT
    order_id,
    estimated_prep_time_min,
    actual_delivery_time_min,
    total_fulfillment_time_min,

    estimated_prep_time_min
        + actual_delivery_time_min AS calculated_time

FROM raw_food_delivery

WHERE ABS(
    total_fulfillment_time_min -
    (estimated_prep_time_min + actual_delivery_time_min)
) > 0.02;

-- Analyze order channels

SELECT
    order_channel,
    COUNT(*) AS total_orders,
    MIN(delivery_distance_km) AS min_distance,
    MAX(delivery_distance_km) AS max_distance,
    ROUND(AVG(delivery_distance_km), 2) AS avg_distance,
    ROUND(AVG(actual_delivery_time_min), 2) AS avg_delivery_time,
    ROUND(AVG(delivery_fee_usd), 2) AS avg_delivery_fee

FROM raw_food_delivery

GROUP BY order_channel
ORDER BY total_orders DESC;

-- Identify orders with negative estimated margins

SELECT
    order_id,
    metro_city,
    order_channel,
    order_value_usd,
    discount_applied_usd,
    estimated_restaurant_net_margin_usd

FROM raw_food_delivery

WHERE estimated_restaurant_net_margin_usd < 0

ORDER BY estimated_restaurant_net_margin_usd ASC;

-- Check missing values across all columns

SELECT
    column_name,
    COUNT(*) FILTER (
        WHERE column_value IS NULL
    ) AS missing_values
FROM raw_food_delivery AS r
CROSS JOIN LATERAL
    jsonb_each_text(to_jsonb(r))
    AS j(column_name, column_value)
GROUP BY column_name
ORDER BY missing_values DESC, column_name;

-- Check for empty text values

SELECT
    column_name,
    COUNT(*) AS empty_values
FROM raw_food_delivery AS r
CROSS JOIN LATERAL
    jsonb_each_text(to_jsonb(r))
    AS j(column_name, column_value)
WHERE TRIM(column_value) = ''
GROUP BY column_name
ORDER BY empty_values DESC;

-- Check for complete duplicate records

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT r.*) AS unique_rows,
    COUNT(*) - COUNT(DISTINCT r.*)
        AS duplicate_rows
FROM raw_food_delivery AS r;

-- Compare stored and calculated discount percentages

SELECT
    order_id,
    order_value_usd,
    discount_applied_usd,
    discount_percentage,

    ROUND(
        discount_applied_usd /
        NULLIF(order_value_usd, 0) * 100,
        4
    ) AS calculated_discount_percentage

FROM raw_food_delivery
LIMIT 20;

-- Analyze customer satisfaction classification

SELECT
    customer_satisfaction_tier,
    COUNT(*) AS total_orders,
    MIN(customer_rating) AS min_rating,
    MAX(customer_rating) AS max_rating,
    ROUND(AVG(customer_rating), 2) AS avg_rating

FROM raw_food_delivery

GROUP BY customer_satisfaction_tier
ORDER BY avg_rating DESC;

-- Validate discount percentage across all records

SELECT
    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE ABS(
            discount_percentage -
            ROUND(
                discount_applied_usd /
                NULLIF(order_value_usd, 0) * 100,
                2
            )
        ) > 0.01
    ) AS inconsistent_discounts

FROM raw_food_delivery;