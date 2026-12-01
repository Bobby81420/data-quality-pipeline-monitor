
USE data_quality_monitor;

-- Insert sample data only when the raw table is empty.
INSERT INTO raw_orders (
    order_id,
    customer_name,
    order_date,
    order_amount,
    order_status
)
SELECT
    sample.order_id,
    sample.customer_name,
    sample.order_date,
    sample.order_amount,
    sample.order_status
FROM (
    SELECT 101 AS order_id, 'Ravi' AS customer_name,
           CAST('2026-11-25' AS DATE) AS order_date,
           1200.00 AS order_amount, 'Delivered' AS order_status
    UNION ALL
    SELECT 102, 'Priya', '2026-11-25', 850.00, 'Pending'
    UNION ALL
    SELECT 103, 'Kiran', '2026-11-26', 500.00, 'Delivered'
    UNION ALL
    SELECT 103, 'Kiran', '2026-11-26', 500.00, 'Delivered'
    UNION ALL
    SELECT 104, NULL, '2026-11-27', 700.00, 'Pending'
    UNION ALL
    SELECT 105, 'Sita', '2026-11-27', -200.00, 'Delivered'
   UNION ALL
    SELECT 106, 'Arjun', '2026-11-28', 950.00, 'Delivered'
) AS sample
WHERE NOT EXISTS (
    SELECT 1
    FROM raw_orders
);
