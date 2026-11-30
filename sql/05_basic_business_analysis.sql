-- Project: Global Food Delivery Market Analysis
-- File: 05_basic_business_analysis.sql
-- Description: Exploratory business analysis
-- Database: PostgreSQL 18

-- Query 1: Overall business performance
-- Business Question: What are the overall financial and customer satisfaction indicators of the market?

SELECT
    COUNT(*) AS total_orders,

    ROUND(SUM(f.order_value_usd), 2)
        AS gross_order_value,

    ROUND(AVG(f.order_value_usd), 2)
        AS average_order_value,

    ROUND(SUM(f.discount_applied_usd), 2)
        AS total_discounts,

    ROUND(SUM(f.delivery_fee_usd), 2)
        AS total_delivery_fees,

    ROUND(SUM(
        f.order_value_usd
        - f.discount_applied_usd
        + f.delivery_fee_usd
    ), 2) AS total_customer_payment,

    ROUND(SUM(f.estimated_restaurant_net_margin_usd), 2)
        AS total_estimated_margin,

    ROUND(AVG(cf.customer_rating), 2)
        AS average_customer_rating

FROM orders AS o

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id;

-- Query 2: Order distribution by city
-- Business Question: Which cities have the highest order volume?

SELECT
    c.city_name,

    COUNT(o.order_id) AS total_orders,

    ROUND(
        COUNT(o.order_id) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS order_share_percentage

FROM orders AS o

INNER JOIN cities AS c
    ON o.city_id = c.city_id

GROUP BY c.city_name

ORDER BY total_orders DESC;

-- Query 3: Financial performance by city
-- Business Question: Which cities generate the highest gross order value and estimated restaurant margin?

SELECT
    c.city_name,

    COUNT(o.order_id) AS total_orders,

    ROUND(SUM(f.order_value_usd), 2)
        AS gross_order_value,

    ROUND(AVG(f.order_value_usd), 2)
        AS average_order_value,

    ROUND(SUM(f.estimated_restaurant_net_margin_usd), 2)
        AS total_estimated_margin,

    ROUND(AVG(f.estimated_restaurant_net_margin_usd), 2)
        AS average_estimated_margin

FROM orders AS o

INNER JOIN cities AS c
    ON o.city_id = c.city_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

GROUP BY c.city_name

ORDER BY total_estimated_margin DESC;

-- Query 4: Cuisine category performance
-- Business Question: Which cuisine categories are the most popular and financially successful?

SELECT
    cu.cuisine_name,

    COUNT(o.order_id) AS total_orders,

    ROUND(SUM(f.order_value_usd), 2)
        AS gross_order_value,

    ROUND(AVG(f.order_value_usd), 2)
        AS average_order_value,

    ROUND(SUM(f.estimated_restaurant_net_margin_usd), 2)
        AS total_estimated_margin,

    ROUND(AVG(cf.customer_rating), 2)
        AS average_rating

FROM orders AS o

INNER JOIN cuisines AS cu
    ON o.cuisine_id = cu.cuisine_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id

GROUP BY cu.cuisine_name

ORDER BY total_orders DESC;

-- Query 5: Order channel performance
-- Business Question: Which order channel demonstrates the best financial performance and customer satisfaction?

SELECT
    oc.channel_name,

    COUNT(o.order_id) AS total_orders,

    ROUND(SUM(f.order_value_usd), 2)
        AS gross_order_value,

    ROUND(AVG(f.order_value_usd), 2)
        AS average_order_value,

    ROUND(AVG(f.estimated_restaurant_net_margin_usd), 2)
        AS average_estimated_margin,

    ROUND(AVG(cf.customer_rating), 2)
        AS average_rating

FROM orders AS o

INNER JOIN order_channels AS oc
    ON o.channel_id = oc.channel_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id

GROUP BY oc.channel_name

ORDER BY total_orders DESC;

-- Query 6: Restaurant price tier performance
-- Business Question: Which restaurant price segment
-- demonstrates the strongest financial performance?

SELECT
    pt.tier_name,
    COUNT(o.order_id) AS total_orders,

    ROUND(AVG(f.order_value_usd), 2)
        AS average_order_value,

    ROUND(SUM(f.estimated_restaurant_net_margin_usd), 2)
        AS total_estimated_margin,

    ROUND(AVG(f.estimated_restaurant_net_margin_usd), 2)
        AS average_estimated_margin,

    ROUND(AVG(cf.customer_rating), 2)
        AS average_rating

FROM orders AS o

INNER JOIN price_tiers AS pt
    ON o.price_tier_id = pt.price_tier_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id

GROUP BY pt.tier_name

ORDER BY average_estimated_margin DESC;

-- Query 7: Discount strategy analysis
-- Business Question: How are discounts associated
-- with financial performance and customer satisfaction?

SELECT
    CASE
        WHEN f.discount_applied_usd = 0
            THEN 'No Discount'

        WHEN f.discount_applied_usd /
             f.order_value_usd * 100 <= 10
            THEN 'Low Discount'

        WHEN f.discount_applied_usd /
             f.order_value_usd * 100 <= 20
            THEN 'Medium Discount'

        ELSE 'High Discount'
    END AS discount_category,

    COUNT(*) AS total_orders,

    ROUND(AVG(f.order_value_usd), 2)
        AS average_order_value,

    ROUND(AVG(f.discount_applied_usd), 2)
        AS average_discount,

    ROUND(AVG(f.estimated_restaurant_net_margin_usd), 2)
        AS average_estimated_margin,

    ROUND(AVG(cf.customer_rating), 2)
        AS average_rating

FROM order_financials AS f

INNER JOIN customer_feedback AS cf
    ON f.order_id = cf.order_id

GROUP BY discount_category

ORDER BY average_discount;

-- Query 8: Negative margin analysis by city
-- Business Question: Which cities have the highest
-- proportion of negative-margin orders?

SELECT
    c.city_name,

    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE f.estimated_restaurant_net_margin_usd < 0
    ) AS negative_margin_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE f.estimated_restaurant_net_margin_usd < 0
        ) * 100.0 / COUNT(*),
        2
    ) AS negative_margin_percentage,

    ROUND(
        COALESCE(
            SUM(f.estimated_restaurant_net_margin_usd)
            FILTER (
                WHERE f.estimated_restaurant_net_margin_usd < 0
            ),
            0
        ),
        2
    ) AS total_negative_margin

FROM orders AS o

INNER JOIN cities AS c
    ON o.city_id = c.city_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

GROUP BY c.city_name

HAVING COUNT(*) FILTER (
    WHERE f.estimated_restaurant_net_margin_usd < 0
) > 0

ORDER BY negative_margin_percentage DESC;

-- Query 9: Customer satisfaction segmentation
-- Business Question: How are orders distributed
-- across customer satisfaction levels?

SELECT
    CASE
        WHEN customer_rating = 5
            THEN 'Delighted'

        WHEN customer_rating >= 4
            THEN 'Satisfied'

        WHEN customer_rating >= 3
            THEN 'Neutral'

        ELSE 'Dissatisfied'
    END AS satisfaction_category,

    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM customer_feedback),
        2
    ) AS percentage,

    ROUND(AVG(customer_rating), 2)
        AS average_rating

FROM customer_feedback

GROUP BY satisfaction_category

ORDER BY average_rating DESC;

-- Query 10: Weather impact on delivery performance
-- Business Question: How are weather conditions
-- associated with delivery efficiency and satisfaction?

SELECT
    w.weather_name,

    COUNT(*) AS total_orders,

    ROUND(AVG(d.delivery_distance_km), 2)
        AS average_distance_km,

    ROUND(AVG(d.actual_delivery_time_min), 2)
        AS average_delivery_time,

    ROUND(AVG(
        d.estimated_prep_time_min
        + d.actual_delivery_time_min
    ), 2) AS average_fulfillment_time,

    ROUND(AVG(
        d.delivery_distance_km * 60.0 /
        NULLIF(d.actual_delivery_time_min, 0)
    ), 2) AS average_delivery_speed_kmh,

    ROUND(AVG(cf.customer_rating), 2)
        AS average_rating

FROM orders AS o

INNER JOIN order_channels AS oc
    ON o.channel_id = oc.channel_id

INNER JOIN delivery_operations AS d
    ON o.order_id = d.order_id

INNER JOIN weather_conditions AS w
    ON d.weather_id = w.weather_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id

WHERE oc.channel_name = 'Online Delivery App'

GROUP BY w.weather_name

ORDER BY average_delivery_time DESC;

