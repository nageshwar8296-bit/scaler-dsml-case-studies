-- ============================================================================
-- TARGET BRAZIL E-COMMERCE ANALYSIS
-- Section 3: Evolution of E-Commerce Orders in Brazil (Q3)
-- ============================================================================
-- Platform: MySQL
-- Dataset: Target (Brazilian E-commerce)
-- ============================================================================

-- -----------------------------------------------------------------------------
-- 3.1 Month on month orders by states
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_state AS state,
    EXTRACT(YEAR FROM order_purchase_timestamp) AS Year,
    EXTRACT(MONTH FROM order_purchase_timestamp) AS Month,
    COUNT(order_id) AS orders_count
FROM Target.customers c 
JOIN Target.orders o 
USING(customer_id)
GROUP BY 1, 2, 3
ORDER BY year, month, state, orders_count DESC;

/*
Sample Results:
| state | Year | Month | orders_count |
|-------|------|-------|--------------|
| RR    | 2016 | 9     | 1            |
| RS    | 2016 | 9     | 1            |
| SP    | 2016 | 9     | 2            |
| AL    | 2016 | 10    | 2            |
| BA    | 2016 | 10    | 4            |
| CE    | 2016 | 10    | 8            |
| DF    | 2016 | 10    | 6            |
| ES    | 2016 | 10    | 4            |
| GO    | 2016 | 10    | 9            |
*/


-- -----------------------------------------------------------------------------
-- 3.2 Distribution of customers across the states in Brazil
-- -----------------------------------------------------------------------------
SELECT 
    customer_state AS state,
    COUNT(DISTINCT customer_id) AS customer_count
FROM Target.customers
GROUP BY 1
ORDER BY customer_count DESC;

/*
Results:
| state | customer_count |
|-------|----------------|
| SP    | 41746          |  ← São Paulo dominates
| RJ    | 12852          |
| MG    | 11635          |
| RS    | 5466           |
| PR    | 5045           |
| SC    | 3637           |
| BA    | 3380           |
| DF    | 2140           |
| ES    | 2033           |

INSIGHT: São Paulo (SP) has the highest customer base with 41,746 customers,
followed by Rio de Janeiro (RJ) and Minas Gerais (MG).
The Southeast region dominates the customer distribution.
*/
