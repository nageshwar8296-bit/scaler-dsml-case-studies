-- ============================================================================
-- TARGET BRAZIL E-COMMERCE ANALYSIS
-- Section 4: Impact on Economy (Q4)
-- ============================================================================
-- Platform: MySQL
-- Dataset: Target (Brazilian E-commerce)
-- ============================================================================

-- -----------------------------------------------------------------------------
-- 4.1 Percentage increase in cost of orders from 2017 to 2018
-- (Including months between Jan to Aug only)
-- Using payment_value column from payments table
-- -----------------------------------------------------------------------------
WITH c AS (
    SELECT 
        EXTRACT(YEAR FROM DATE(order_purchase_timestamp)) AS year,
        EXTRACT(MONTH FROM DATE(order_purchase_timestamp)) AS month,
        ROUND(SUM(p.payment_value), 2) AS pay_value
    FROM Target.orders o
    JOIN Target.payments p
    USING(order_id)
    GROUP BY 1, 2
)
SELECT 
    *,
    (pay_value - LAG(pay_value, 1) OVER(ORDER BY year, month)) * 100 / 
    LAG(pay_value, 1) OVER(ORDER BY year, month) AS inc
FROM c
WHERE year BETWEEN 2017 AND 2018 
  AND month BETWEEN 1 AND 8
ORDER BY year, month;

/*
Results:
| year | month | pay_value   | inc (% increase)    |
|------|-------|-------------|---------------------|
| 2017 | 1     | 138488.04   | null                |
| 2017 | 2     | 291908.01   | 110.78              |
| 2017 | 3     | 449863.60   | 54.11               |
| 2017 | 4     | 417788.03   | -7.13               |
| 2017 | 5     | 592918.82   | 41.92               |
| 2017 | 6     | 511276.38   | -13.77              |
| 2017 | 7     | 592382.92   | 15.86               |
| 2017 | 8     | 674396.32   | 13.84               |
| 2018 | 1     | 1115004.18  | 65.33               |  ← Significant YoY growth

INSIGHT: January 2018 shows 65.33% increase compared to previous month,
indicating strong year-over-year growth in the e-commerce segment.
*/


-- -----------------------------------------------------------------------------
-- 4.2 Mean & Sum of price and freight value by customer state
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_state,
    ROUND(SUM(t.price), 2) AS sum_price,
    ROUND(AVG(t.price), 2) AS mean_price,
    ROUND(SUM(t.freight_value), 2) AS sum_freight,
    ROUND(AVG(t.freight_value), 2) AS mean_freight
FROM Target.customers c
JOIN Target.orders o
USING(customer_id)
JOIN Target.order_items t
USING(order_id)
GROUP BY 1;

/*
Results:
| customer_state | sum_price   | mean_price | sum_freight | mean_freight |
|----------------|-------------|------------|-------------|--------------|
| RN             | 83034.98    | 156.97     | 18860.10    | 35.65        |
| CE             | 227254.71   | 153.76     | 48351.59    | 32.71        |
| RS             | 750304.02   | 120.34     | 135522.74   | 21.74        |
| SC             | 520553.34   | 124.65     | 89660.26    | 21.47        |
| SP             | 5202955.05  | 109.65     | 718723.07   | 15.15        |  ← Lowest freight
| MG             | 1585308.03  | 120.75     | 270853.46   | 20.63        |
| BA             | 511349.99   | 134.60     | 100156.68   | 26.36        |
| RJ             | 1824092.67  | 125.12     | 305589.31   | 20.96        |

INSIGHT: São Paulo (SP) has the lowest mean freight (15.15) due to
proximity to major distribution centers. Northern states like RN 
have higher freight costs (35.65).
*/
