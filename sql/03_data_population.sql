-- Project: Global Food Delivery Market Analysis
-- File: 03_data_population.sql
-- Description: Populate relational database tables

-- Populate cities reference table

INSERT INTO cities (city_name)
SELECT DISTINCT metro_city
FROM raw_food_delivery
ORDER BY metro_city;

SELECT *
FROM cities
ORDER BY city_id;

-- Populate cuisines reference table

INSERT INTO cuisines (cuisine_name)
SELECT DISTINCT cuisine_category
FROM raw_food_delivery
ORDER BY cuisine_category;

SELECT *
FROM cuisines
ORDER BY cuisine_id;

-- Populate order channels reference table

INSERT INTO order_channels (channel_name)
SELECT DISTINCT order_channel
FROM raw_food_delivery
ORDER BY order_channel;

SELECT *
FROM order_channels
ORDER BY channel_id;

-- Populate weather conditions reference table

INSERT INTO weather_conditions (weather_name)
SELECT DISTINCT weather_condition
FROM raw_food_delivery
ORDER BY weather_condition;

SELECT *
FROM weather_conditions
ORDER BY weather_id;

-- Populate restaurant price tiers reference table

INSERT INTO price_tiers (tier_name)
SELECT DISTINCT restaurant_price_tier
FROM raw_food_delivery
ORDER BY restaurant_price_tier;

SELECT *
FROM price_tiers
ORDER BY price_tier_id;

-- Verify reference table record counts

SELECT 'cities' AS table_name,
       COUNT(*) AS total_records
FROM cities

UNION ALL

SELECT 'cuisines', COUNT(*)
FROM cuisines

UNION ALL

SELECT 'order_channels', COUNT(*)
FROM order_channels

UNION ALL

SELECT 'weather_conditions', COUNT(*)
FROM weather_conditions

UNION ALL

SELECT 'price_tiers', COUNT(*)
FROM price_tiers;