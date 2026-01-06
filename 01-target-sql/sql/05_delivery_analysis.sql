-- ============================================================================
-- TARGET BRAZIL E-COMMERCE ANALYSIS
-- Section 5: Analysis on Sales, Freight and Delivery Time (Q5)
-- ============================================================================
-- Platform: MySQL
-- Dataset: Target (Brazilian E-commerce)
-- ============================================================================

-- -----------------------------------------------------------------------------
-- 5.1 Calculate days between purchasing, delivering and estimated delivery
-- -----------------------------------------------------------------------------
SELECT
    order_id,
    DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)
        AS time_between_purchase_and_delivery,
    DATEDIFF(order_estimated_delivery_date, order_purchase_timestamp)
        AS time_between_purchase_and_estimate
FROM Target.orders;

/*
Sample Results:
| order_id                         | time_between_purchase_and_delivery | time_between_purchase_and_estimate |
|----------------------------------|------------------------------------|------------------------------------|
| f88aac7ebccb37f19725a07533...    | null                               | 50                                 |
| 790cd37689193dca0d00d2feb...     | null                               | 6                                  |
| 49db7943d60b6805c3a41f547...     | null                               | 44                                 |
*/


-- -----------------------------------------------------------------------------
-- 5.2 Find time_to_delivery & diff_estimated_delivery
-- time_to_delivery = order_delivered_customer_date - order_purchase_timestamp
-- diff_estimated_delivery = order_delivered_customer_date - order_estimated_delivery_date
-- -----------------------------------------------------------------------------
SELECT
    order_id,
    DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)
        AS time_to_delivery,
    DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date)
        AS diff_estimated_delivery
FROM Target.orders;

/*
Results:
| order_id                    | time_to_delivery | diff_estimated_delivery |
|-----------------------------|------------------|-------------------------|
| f6a877539f5379...           | 30               | 12                      |
| 2c45c33d2f9cb8ff8b1c86cc28c | 30               | -28                     |  ← Delivered early
| 65d1e226dfaeb8cdc42f665422  | 35               | -16                     |
| 635c894d068ac37e6e03dc54e   | 30               | -1                      |
| 3b97562c3aee8bdedcb5c2e45   | 32               | 0                       |  ← On time
| 68f47f50f04c4cb6774570cfde3 | 29               | -1                      |
| 276e9ec344d3bf029ff83a161c  | 43               | 4                       |  ← Delivered late
| 54e1a3c2b97fb0809da548a59f  | 40               | 4                       |
*/


-- -----------------------------------------------------------------------------
-- 5.3 Group data by state - mean freight, time_to_delivery, diff_estimated_delivery
-- -----------------------------------------------------------------------------
SELECT DISTINCT 
    c.customer_state,
    ROUND(AVG(t.freight_value), 2) AS mean_freight,
    ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)), 3)
        AS time_to_delivery,
    ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date)), 3)
        AS diff_estimated_delivery
FROM Target.orders o
JOIN Target.customers c
USING(customer_id)
JOIN Target.order_items t
USING(order_id)
GROUP BY 1;

/*
Results:
| customer_state | mean_freight | time_to_delivery | diff_estimated_delivery |
|----------------|--------------|------------------|-------------------------|
| MT             | 28.17        | 17.508           | -13.639                 |
| MA             | 38.26        | 21.204           | -9.11                   |
| AL             | 35.84        | 23.993           | -7.977                  |
| SP             | 15.15        | 8.26             | -10.266                 |  ← Fastest delivery
| MG             | 20.63        | 11.516           | -12.397                 |
| PE             | 32.92        | 17.792           | -12.552                 |
| RJ             | 20.96        | 14.689           | -11.144                 |
*/


-- -----------------------------------------------------------------------------
-- 5.4 Top 5 states with HIGHEST average freight value
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_state,
    ROUND(AVG(t.freight_value), 2) AS mean_freight
FROM Target.customers c
JOIN Target.orders
USING(customer_id)
JOIN Target.order_items t
USING(order_id)
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

/*
Results - HIGHEST Freight:
| customer_state | mean_freight |
|----------------|--------------|
| RR             | 42.98        |  ← Roraima (remote Northern state)
| PB             | 42.72        |
| RO             | 41.07        |
| AC             | 40.07        |
| PI             | 39.15        |

INSIGHT: Northern states (RR, RO, AC) have highest freight costs
due to geographic remoteness from distribution centers.
*/


-- -----------------------------------------------------------------------------
-- 5.5 Top 5 states with LOWEST average freight value
-- (Change ORDER BY to ASC)
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_state,
    ROUND(AVG(t.freight_value), 2) AS mean_freight
FROM Target.customers c
JOIN Target.orders
USING(customer_id)
JOIN Target.order_items t
USING(order_id)
GROUP BY 1
ORDER BY 2 ASC
LIMIT 5;

/*
Results - LOWEST Freight:
| customer_state | mean_freight |
|----------------|--------------|
| SP             | 15.15        |  ← São Paulo (major hub)
| PR             | ~18          |
| MG             | 20.63        |
| RJ             | 20.96        |
| SC             | 21.47        |
*/


-- -----------------------------------------------------------------------------
-- 5.6 Top 5 states with LOWEST average time to delivery (Fastest)
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_state,
    ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)), 3)
        AS time_to_delivery
FROM Target.customers c
JOIN Target.orders
USING(customer_id)
GROUP BY 1
ORDER BY 2
LIMIT 5;

/*
Results - FASTEST Delivery:
| customer_state | time_to_delivery |
|----------------|------------------|
| SP             | 8.298            |  ← São Paulo (fastest)
| PR             | 11.527           |
| MG             | 11.544           |
| DF             | 12.509           |
| SC             | 14.48            |

INSIGHT: SP has fastest delivery (8.3 days avg) due to proximity
to major fulfillment centers.
*/


-- -----------------------------------------------------------------------------
-- 5.7 Top 5 states where delivery is FAST vs NOT FAST compared to estimated date
-- -----------------------------------------------------------------------------
SELECT DISTINCT * FROM (
    SELECT 
        *,
        DENSE_RANK() OVER(ORDER BY speed_delivery) AS rnk_2
    FROM (
        SELECT DISTINCT
            c.customer_state,
            DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date)
                AS speed_delivery
        FROM Target.orders AS o
        JOIN Target.order_items AS t USING(order_id)
        JOIN Target.customers AS c USING(customer_id)
        WHERE order_delivered_customer_date IS NOT NULL
        ORDER BY speed_delivery DESC
        LIMIT 5
    )
) AS a
JOIN (
    SELECT 
        *,
        DENSE_RANK() OVER(ORDER BY speed_delivery_2) AS rnk_1
    FROM (
        SELECT DISTINCT 
            c.customer_state,
            DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date)
                AS speed_delivery_2
        FROM Target.orders AS o
        JOIN Target.order_items AS t USING(order_id)
        JOIN Target.customers AS c USING(customer_id)
        WHERE order_delivered_customer_date IS NOT NULL
        ORDER BY speed_delivery_2
        LIMIT 5
    )
) AS b
ON b.rnk_1 = a.rnk_2
WHERE speed_delivery_2 IS NOT NULL AND speed_delivery IS NOT NULL
ORDER BY rnk_1;

/*
Results:
| customer_state | speed_delivery | rnk_2 | customer_state_1 | speed_delivery_2 | rnk_1 |
|----------------|----------------|-------|------------------|------------------|-------|
| SE             | 166            | 1     | SP               | -146             | 1     |
| SP             | 167            | 2     | MA               | -139             | 2     |
| SP             | 175            | 3     | RS               | -134             | 3     |
| ES             | 181            | 4     | SP               | -123             | 4     |
| RJ             | 188            | 5     | RJ               | -108             | 5     |

INSIGHT: 
- FASTEST vs Estimate: SP (-146 days), MA (-139), RS (-134) - delivered much earlier
- SLOWEST vs Estimate: SE (166 days late), ES (181), RJ (188) - significantly delayed
*/
