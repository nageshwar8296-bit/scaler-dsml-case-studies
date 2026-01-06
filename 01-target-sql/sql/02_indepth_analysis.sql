-- ============================================================================
-- TARGET BRAZIL E-COMMERCE ANALYSIS
-- Section 2: In-Depth Exploration (Q2)
-- ============================================================================
-- Platform: MySQL
-- Dataset: Target (Brazilian E-commerce)
-- ============================================================================

-- -----------------------------------------------------------------------------
-- 2.1 Growing trend in e-commerce - Monthly seasonality analysis
-- Is there a growing trend on e-commerce in Brazil? 
-- Can we see some seasonality with peaks at specific months?
-- -----------------------------------------------------------------------------
SELECT 
    COUNT(order_id) AS orders_count,
    EXTRACT(YEAR FROM order_purchase_timestamp) AS Year,
    EXTRACT(MONTH FROM order_purchase_timestamp) AS Month
FROM Target.orders
GROUP BY Year, Month
ORDER BY orders_count DESC;

/*
Results (Top months by order count):
| orders_count | Year | Month |
|--------------|------|-------|
| 7544         | 2017 | 11    |  ← November 2017 (Black Friday peak)
| 7269         | 2018 | 1     |
| 7211         | 2018 | 3     |
| 6939         | 2018 | 4     |
| 6873         | 2018 | 5     |
| 6728         | 2018 | 2     |
| 6512         | 2018 | 8     |
| 6292         | 2018 | 7     |

INSIGHT: November 2017 shows the highest order count (7544), 
indicating strong Black Friday adoption in Brazil.
2018 shows consistently high order volumes across months.
*/


-- -----------------------------------------------------------------------------
-- 2.2 Time of day when Brazilian customers tend to buy
-- Categories: Dawn (3-6), Morning (7-12), Afternoon (13-18), Night (else)
-- -----------------------------------------------------------------------------
SELECT 
    CASE
        WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 3 AND 6 THEN 'Dawn'
        WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 7 AND 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 13 AND 18 THEN 'Afternoon'
        ELSE 'Night'
    END AS time_of_purc,
    COUNT(customer_id) AS customer_count
FROM Target.orders
GROUP BY time_of_purc
ORDER BY customer_count DESC;

/*
Results:
| time_of_purc | customer_count |
|--------------|----------------|
| Afternoon    | 38135          |  ← Peak shopping time
| Night        | 32405          |
| Morning      | 27733          |
| Dawn         | 1168           |

INSIGHT: Afternoon (1 PM - 6 PM) is the most popular shopping time,
followed by Night. Dawn has minimal activity.
*/
