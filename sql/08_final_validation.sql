-- Project: Global Food Delivery Market Analysis
-- File: 08_final_validation.sql
-- Description: Final database integrity validation
-- Database: PostgreSQL 18

-- Verify the current database

SELECT current_database();

-- Verify the final database structure

SELECT
    table_type,
    COUNT(*) AS total_objects

FROM information_schema.tables

WHERE table_schema = 'public'

GROUP BY table_type

ORDER BY table_type;

-- Verify the total number of indexes

SELECT
    COUNT(*) AS total_indexes

FROM pg_indexes

WHERE schemaname = 'public';

-- Verify order integrity across analytical tables

SELECT
    COUNT(*) AS total_joined_orders,

    COUNT(DISTINCT o.order_id)
        AS unique_orders,

    COUNT(*) - COUNT(DISTINCT o.order_id)
        AS duplicate_orders

FROM orders AS o

INNER JOIN order_financials AS f
    ON o.order_id = f.order_id

INNER JOIN delivery_operations AS d
    ON o.order_id = d.order_id

INNER JOIN customer_feedback AS cf
    ON o.order_id = cf.order_id;

-- Final Database Validation Results
--
-- Database: hr
-- PostgreSQL Version: 18
-- Total base tables: 10
-- Total analytical views: 4
-- Total indexes: 21
-- Total joined orders: 8000
-- Unique orders: 8000
-- Duplicate orders: 0
--
-- Conclusion:
-- All final database validation checks passed.
-- The analytical tables contain all 8000 orders
-- without duplication or record loss during joins.
-- The database is ready for business analysis
-- and project documentation.