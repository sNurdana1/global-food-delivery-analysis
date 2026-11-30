-- Project: Global Food Delivery Market Analysis
-- File: 04_crud_operations.sql
-- Description: Demonstrate CRUD operations and transactions

-- Start a transaction

BEGIN;

-- Insert a test city

INSERT INTO cities (city_name)
VALUES ('Test City')
RETURNING *;

-- Retrieve the test city

SELECT *
FROM cities
WHERE city_name = 'Test City';

-- Update the test city name

UPDATE cities
SET city_name = 'Updated Test City'
WHERE city_name = 'Test City'
RETURNING *;

-- Delete the test city

DELETE FROM cities
WHERE city_name = 'Updated Test City'
RETURNING *;

-- Roll back all transactional changes

ROLLBACK;

-- Verify that the original city records remain unchanged

SELECT COUNT(*) AS total_cities
FROM cities;