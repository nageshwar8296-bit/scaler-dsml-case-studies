-- ============================================================================
-- TARGET BRAZIL E-COMMERCE ANALYSIS
-- Section 1: Initial Data Exploration (Q1)
-- ============================================================================
-- Platform: MySQL
-- Dataset: Target (Brazilian E-commerce)
-- ============================================================================

-- -----------------------------------------------------------------------------
-- 1.1 Data type of columns in a table
-- -----------------------------------------------------------------------------
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Target' AND TABLE_NAME = 'geolocation';

/*
Results:
| COLUMN_NAME                 | DATA_TYPE |
|-----------------------------|-----------|
| geolocation_zip_code_prefix | INT       |
| geolocation_lat             | DOUBLE    |
| geolocation_lng             | DOUBLE    |
| geolocation_city            | VARCHAR   |
| geolocation_state           | VARCHAR   |
*/


-- -----------------------------------------------------------------------------
-- 1.2 Time period for which the data is given
-- -----------------------------------------------------------------------------
SELECT CREATE_TIME, UPDATE_TIME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'Target' AND TABLE_NAME = 'orders';

/*
Results:
| creation_time   | last_modified_time |
|-----------------|-------------------|
| 1680417064918   | 1680417064918     |
*/


-- -----------------------------------------------------------------------------
-- 1.3 Cities and States of customers ordered during the given period
-- -----------------------------------------------------------------------------
SELECT DISTINCT c.customer_id, c.customer_city, c.customer_state
FROM Target.customers AS c
JOIN Target.orders AS o
USING(customer_id)
WHERE o.order_purchase_timestamp BETWEEN 
    (SELECT MIN(order_purchase_timestamp) FROM Target.orders) 
    AND 
    (SELECT MAX(order_purchase_timestamp) FROM Target.orders);

/*
Sample Results:
| customer_id                      | customer_city | customer_state |
|----------------------------------|---------------|----------------|
| 0735e7e4298a2ebbb46649346...     | acu           | RN             |
| 903b3d86e3990db01619a4ebe...     | acu           | RN             |
| 38c97666e962d4fea7fd6a83e6...    | acu           | RN             |
| 77c2f46cf580f4874c9a5751c2...    | ico           | CE             |
| 4d3ef4cfffb8ad4767c199c36a4...   | ico           | CE             |
*/
