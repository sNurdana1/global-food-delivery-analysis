-- Project: Global Food Delivery Market Analysis
-- File: 06_advanced_business_analysis.sql
-- Description: Advanced SQL and strategic business analysis
-- Database: PostgreSQL 18

-- Query 11: City performance ranking
-- Business Question: How do cities rank based on
-- order volume and financial performance?

WITH city_performance AS (

    SELECT
        c.city_name,

        COUNT(o.order_id) AS total_orders,

        SUM(f.estimated_restaurant_net_margin_usd)
            AS total_estimated_margin,

        AVG(f.estimated_restaurant_net_margin_usd)
            AS average_estimated_margin

    FROM orders AS o

    INNER JOIN cities AS c
        ON o.city_id = c.city_id

    INNER JOIN order_financials AS f
        ON o.order_id = f.order_id

    GROUP BY c.city_name
)

SELECT
    city_name,
    total_orders,

    ROUND(total_estimated_margin, 2)
        AS total_estimated_margin,

    ROUND(average_estimated_margin, 2)
        AS average_estimated_margin,

    RANK() OVER (
        ORDER BY total_orders DESC
    ) AS order_volume_rank,

    RANK() OVER (
        ORDER BY total_estimated_margin DESC
    ) AS total_margin_rank,

    RANK() OVER (
        ORDER BY average_estimated_margin DESC
    ) AS average_margin_rank

FROM city_performance

ORDER BY order_volume_rank;

-- Query 12: Top 3 cuisine categories in each city
-- Business Question: What are the most popular
-- cuisine categories within each city?

WITH cuisine_performance AS (

    SELECT
        c.city_name,
        cu.cuisine_name,

        COUNT(o.order_id) AS total_orders,

        SUM(f.order_value_usd)
            AS gross_order_value

    FROM orders AS o

    INNER JOIN cities AS c
        ON o.city_id = c.city_id

    INNER JOIN cuisines AS cu
        ON o.cuisine_id = cu.cuisine_id

    INNER JOIN order_financials AS f
        ON o.order_id = f.order_id

    GROUP BY
        c.city_name,
        cu.cuisine_name
),

ranked_cuisines AS (

    SELECT
        city_name,
        cuisine_name,
        total_orders,
        gross_order_value,

        ROW_NUMBER() OVER (
            PARTITION BY city_name
            ORDER BY total_orders DESC,
                     gross_order_value DESC,
                     cuisine_name ASC
        ) AS cuisine_rank

    FROM cuisine_performance
)

SELECT
    city_name,
    cuisine_name,
    total_orders,
    ROUND(gross_order_value, 2) AS gross_order_value,
    cuisine_rank

FROM ranked_cuisines

WHERE cuisine_rank <= 3

ORDER BY city_name, cuisine_rank;

-- Query 13: Comparison of ranking functions
-- Business Question: How do cuisine categories
-- rank according to rounded customer ratings?

WITH cuisine_ratings AS (

    SELECT
        cu.cuisine_name,

        COUNT(o.order_id) AS total_orders,

        ROUND(AVG(cf.customer_rating), 2)
            AS average_rating

    FROM orders AS o

    INNER JOIN cuisines AS cu
        ON o.cuisine_id = cu.cuisine_id

    INNER JOIN customer_feedback AS cf
        ON o.order_id = cf.order_id

    GROUP BY cu.cuisine_name
)

SELECT
    cuisine_name,
    total_orders,
    average_rating,

    ROW_NUMBER() OVER (
        ORDER BY average_rating DESC,
                 cuisine_name ASC
    ) AS row_number_rank,

    RANK() OVER (
        ORDER BY average_rating DESC
    ) AS standard_rank,

    DENSE_RANK() OVER (
        ORDER BY average_rating DESC
    ) AS dense_rank

FROM cuisine_ratings

ORDER BY row_number_rank;

-- Query 14: Above-average financial performance
-- Business Question: Which cities perform above
-- the overall average estimated margin?

SELECT
    c.city_name,

    COUNT(o.order_id) AS total_orders,

    ROUND(AVG(f.estimated_restaurant_net_margin_usd), 2)
        AS city_average_margin,

    (
        SELECT ROUND(
            AVG(estimated_restaurant_net_margin_usd), 2
        )
        FROM order_financials
    ) AS overall_average_margin,

    ROUND(
        AVG(f.estimated_restaurant_net_margin_usd)
        -
        (
            SELECT AVG(estimated_restaurant_net_margin_usd)
            FROM order_financials
        ),
        2
    ) AS margin_difference

FROM orders AS o

INNER JOIN cities AS c
    ON o.city_id = c.city_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

GROUP BY c.city_name

HAVING AVG(f.estimated_restaurant_net_margin_usd) >

    (
        SELECT AVG(estimated_restaurant_net_margin_usd)
        FROM order_financials
    )

ORDER BY city_average_margin DESC;

-- Query 15: Discount performance within price tiers
-- Business Question: How does discount performance
-- vary across restaurant price segments?

WITH discount_analysis AS (

    SELECT
        pt.tier_name,
        f.order_value_usd,
        f.estimated_restaurant_net_margin_usd,
        cf.customer_rating,

        CASE
            WHEN f.discount_applied_usd = 0
                THEN 'No Discount'

            WHEN f.discount_applied_usd /
                 NULLIF(f.order_value_usd, 0) * 100 <= 10
                THEN 'Low Discount'

            WHEN f.discount_applied_usd /
                 NULLIF(f.order_value_usd, 0) * 100 <= 20
                THEN 'Medium Discount'

            ELSE 'High Discount'
        END AS discount_category

    FROM orders AS o

    INNER JOIN price_tiers AS pt
        ON o.price_tier_id = pt.price_tier_id

    INNER JOIN order_financials AS f
        ON o.order_id = f.order_id

    INNER JOIN customer_feedback AS cf
        ON o.order_id = cf.order_id
),

segment_performance AS (

    SELECT
        tier_name,
        discount_category,

        COUNT(*) AS total_orders,

        AVG(order_value_usd)
            AS average_order_value,

        AVG(estimated_restaurant_net_margin_usd)
            AS average_estimated_margin,

        AVG(customer_rating)
            AS average_rating

    FROM discount_analysis

    GROUP BY
        tier_name,
        discount_category
)

SELECT
    tier_name,
    discount_category,
    total_orders,

    ROUND(average_order_value, 2)
        AS average_order_value,

    ROUND(average_estimated_margin, 2)
        AS average_estimated_margin,

    ROUND(average_rating, 2)
        AS average_rating,

    RANK() OVER (
        PARTITION BY tier_name
        ORDER BY average_estimated_margin DESC
    ) AS discount_performance_rank

FROM segment_performance

ORDER BY
    tier_name,
    discount_performance_rank;

-- Query 16: High-value or highly rated orders
-- Business Question: Which orders meet at least
-- one of the two business performance criteria?

WITH selected_orders AS (

    SELECT order_id
    FROM order_financials
    WHERE order_value_usd >= 50

    UNION

    SELECT order_id
    FROM customer_feedback
    WHERE customer_rating = 5

)

SELECT
    COUNT(*) AS selected_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage_of_all_orders

FROM selected_orders;

-- Query 17: High-value and highly rated orders
-- Business Question: Which orders satisfy both
-- financial and customer satisfaction criteria?

WITH selected_orders AS (

    SELECT order_id
    FROM order_financials
    WHERE order_value_usd >= 50

    INTERSECT

    SELECT order_id
    FROM customer_feedback
    WHERE customer_rating = 5

)

SELECT
    COUNT(*) AS selected_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage_of_all_orders

FROM selected_orders;

-- Query 18: High-value orders without maximum rating
-- Business Question: Which high-value orders
-- do not receive a five-star rating?

WITH selected_orders AS (

    SELECT order_id
    FROM order_financials
    WHERE order_value_usd >= 50

    EXCEPT

    SELECT order_id
    FROM customer_feedback
    WHERE customer_rating = 5

)

SELECT
    COUNT(*) AS selected_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage_of_all_orders

FROM selected_orders;

-- Query 19: Peak-hour delivery performance
-- Business Question: How does delivery performance
-- differ between peak and off-peak hours?

SELECT
    CASE
        WHEN d.is_peak_hour = TRUE
            THEN 'Peak Hours'
        ELSE 'Off-Peak Hours'
    END AS time_category,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(d.estimated_prep_time_min), 2
    ) AS average_prep_time,

    ROUND(
        AVG(d.actual_delivery_time_min), 2
    ) AS average_delivery_time,

    ROUND(
        AVG(
            d.estimated_prep_time_min
            + d.actual_delivery_time_min
        ), 2
    ) AS average_fulfillment_time,

    ROUND(
        AVG(cf.customer_rating), 2
    ) AS average_rating,

    ROUND(
        AVG(f.estimated_restaurant_net_margin_usd), 2
    ) AS average_estimated_margin

FROM orders AS o

INNER JOIN delivery_operations AS d
    ON o.order_id = d.order_id

INNER JOIN order_channels AS oc
    ON o.channel_id = oc.channel_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

WHERE oc.channel_name = 'Online Delivery App'

GROUP BY d.is_peak_hour

ORDER BY total_orders DESC;

-- Query 20: Delivery time and customer satisfaction
-- Business Question: How is delivery duration
-- associated with customer satisfaction?

WITH delivery_analysis AS (

    SELECT
        d.actual_delivery_time_min,
        cf.customer_rating,

        CASE
            WHEN d.actual_delivery_time_min <= 15
                THEN 'Fast Delivery'

            WHEN d.actual_delivery_time_min <= 30
                THEN 'Standard Delivery'

            WHEN d.actual_delivery_time_min <= 45
                THEN 'Slow Delivery'

            ELSE 'Very Slow Delivery'
        END AS delivery_category

    FROM orders AS o

    INNER JOIN delivery_operations AS d
        ON o.order_id = d.order_id

    INNER JOIN customer_feedback AS cf
        ON o.order_id = cf.order_id

    INNER JOIN order_channels AS oc
        ON o.channel_id = oc.channel_id

    WHERE oc.channel_name = 'Online Delivery App'
)

SELECT
    delivery_category,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(actual_delivery_time_min), 2
    ) AS average_delivery_time,

    ROUND(
        AVG(customer_rating), 2
    ) AS average_rating,

    COUNT(*) FILTER (
        WHERE customer_rating < 3
    ) AS dissatisfied_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE customer_rating < 3
        ) * 100.0 / COUNT(*),
        2
    ) AS dissatisfaction_percentage

FROM delivery_analysis

GROUP BY delivery_category

ORDER BY average_delivery_time;