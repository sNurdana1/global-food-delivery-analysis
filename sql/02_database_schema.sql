SELECT current_database();

-- Project: Global Food Delivery Market Analysis
-- File: 02_database_schema.sql
-- Description: Relational database schema creation

-- Create cities reference table

CREATE TABLE cities (
    city_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    city_name VARCHAR(100) NOT NULL UNIQUE
);

-- Create cuisines reference table

CREATE TABLE cuisines (
    cuisine_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cuisine_name VARCHAR(100) NOT NULL UNIQUE
);

-- Create order channels reference table

CREATE TABLE order_channels (
    channel_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    channel_name VARCHAR(100) NOT NULL UNIQUE
);

-- Create weather conditions reference table

CREATE TABLE weather_conditions (
    weather_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    weather_name VARCHAR(100) NOT NULL UNIQUE
);

-- Create restaurant price tiers reference table

CREATE TABLE price_tiers (
    price_tier_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tier_name VARCHAR(100) NOT NULL UNIQUE
);

-- Verify created database tables

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
    AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Create the main orders table

CREATE TABLE orders (
    order_id TEXT PRIMARY KEY,

    city_id INTEGER NOT NULL
        REFERENCES cities(city_id),

    cuisine_id INTEGER NOT NULL
        REFERENCES cuisines(cuisine_id),

    channel_id INTEGER NOT NULL
        REFERENCES order_channels(channel_id),

    price_tier_id INTEGER NOT NULL
        REFERENCES price_tiers(price_tier_id)
);

-- Create order financials table

CREATE TABLE order_financials (
    order_id TEXT PRIMARY KEY
        REFERENCES orders(order_id),

    order_value_usd NUMERIC(10, 2) NOT NULL
        CHECK (order_value_usd > 0),

    discount_applied_usd NUMERIC(10, 2) NOT NULL
        CHECK (discount_applied_usd >= 0),

    delivery_fee_usd NUMERIC(10, 2) NOT NULL
        CHECK (delivery_fee_usd >= 0),

    estimated_restaurant_net_margin_usd
        NUMERIC(10, 2) NOT NULL,

    CHECK (discount_applied_usd <= order_value_usd)
);

-- Create delivery operations table

CREATE TABLE delivery_operations (
    order_id TEXT PRIMARY KEY
        REFERENCES orders(order_id),

    weather_id INTEGER NOT NULL
        REFERENCES weather_conditions(weather_id),

    delivery_distance_km NUMERIC(10, 2) NOT NULL
        CHECK (delivery_distance_km >= 0),

    estimated_prep_time_min INTEGER NOT NULL
        CHECK (estimated_prep_time_min > 0),

    actual_delivery_time_min NUMERIC(10, 2) NOT NULL
        CHECK (actual_delivery_time_min >= 0),

    is_peak_hour BOOLEAN NOT NULL,

    logistics_friction_index NUMERIC(10, 4) NOT NULL
);

-- Create customer feedback table

CREATE TABLE customer_feedback (
    order_id TEXT PRIMARY KEY
        REFERENCES orders(order_id),

    customer_rating NUMERIC(3, 2) NOT NULL
        CHECK (customer_rating BETWEEN 1 AND 5),

    primary_satisfaction_driver TEXT NOT NULL
);

-- Verify all created tables

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
    AND table_type = 'BASE TABLE'
ORDER BY table_name;