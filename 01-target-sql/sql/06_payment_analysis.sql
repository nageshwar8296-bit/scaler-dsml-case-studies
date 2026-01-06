-- ============================================================================
-- TARGET BRAZIL E-COMMERCE ANALYSIS
-- Section 6: Payment Type Analysis (Q6)
-- ============================================================================
-- Platform: MySQL
-- Dataset: Target (Brazilian E-commerce)
-- ============================================================================

-- -----------------------------------------------------------------------------
-- 6.1 Month over Month count of orders for different payment types
-- -----------------------------------------------------------------------------
SELECT 
    *,
    ROUND(
        (s.orders_count - (LAG(s.orders_count, 1) OVER(PARTITION BY s.payment_type ORDER BY Year, Month))) * 100 /
        LAG(s.orders_count, 1) OVER(PARTITION BY s.payment_type ORDER BY Year, Month), 
        2
    ) AS m_o_m_per100
FROM (
    SELECT DISTINCT 
        EXTRACT(YEAR FROM order_purchase_timestamp) AS Year,
        EXTRACT(MONTH FROM order_purchase_timestamp) AS Month,
        COUNT(p.order_id) AS orders_count,
        p.payment_type
    FROM Target.payments AS p
    JOIN Target.orders AS o
    USING(order_id)
    GROUP BY p.payment_type, Year, Month
    ORDER BY Year, Month
) AS s
ORDER BY s.payment_type, Year, Month;

/*
Results (UPI Payment Type Sample):
| Year | Month | orders_count | payment_type | m_o_m_per100 |
|------|-------|--------------|--------------|--------------|
| 2016 | 10    | 63           | UPI          | null         |
| 2017 | 1     | 197          | UPI          | 212.70       |  ← Strong growth
| 2017 | 2     | 398          | UPI          | 102.03       |
| 2017 | 3     | 590          | UPI          | 48.24        |
| 2017 | 4     | 496          | UPI          | -15.93       |
| 2017 | 5     | 772          | UPI          | 55.65        |
| 2017 | 6     | 707          | UPI          | -8.42        |

INSIGHT: UPI payments showed strong month-over-month growth,
especially in early 2017 (212.70% increase in January).
*/


-- -----------------------------------------------------------------------------
-- 6.2 Count of orders based on the number of payment installments
-- -----------------------------------------------------------------------------
SELECT 
    p.payment_installments,
    COUNT(p.order_id) AS orders_count
FROM Target.payments AS p
JOIN Target.orders AS o
USING(order_id)
GROUP BY p.payment_installments;

/*
Results:
| payment_installments | orders_count |
|----------------------|--------------|
| 0                    | 2            |
| 1                    | 52546        |  ← Most common (single payment)
| 2                    | 12413        |
| 3                    | 10461        |
| 4                    | 7098         |
| 5                    | ...          |

INSIGHT: Single payment (1 installment) is most popular with 52,546 orders.
However, installment plans (2-10) are also widely used, indicating
Brazilian customers' preference for spreading payments.
*/
