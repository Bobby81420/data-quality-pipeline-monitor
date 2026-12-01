
USE data_quality_monitor;

-- View: identify data quality issues
CREATE OR REPLACE VIEW data_quality_issues AS
SELECT
    record_id,
    order_id,
    CONCAT_WS(
        ', ',
        IF(customer_name IS NULL,
           'Missing customer name', NULL),
        IF(order_amount < 0,
           'Negative order amount', NULL),
        IF(order_status NOT IN (
            'Delivered', 'Pending', 'Cancelled'
        ), 'Invalid order status', NULL),
        IF(order_id IN (
            SELECT order_id
            FROM raw_orders
            GROUP BY order_id
            HAVING COUNT(*) > 1
        ), 'Duplicate order ID', NULL)
    ) AS issue_reasons
FROM raw_orders
WHERE customer_name IS NULL
   OR order_amount < 0
   OR order_status NOT IN (
       'Delivered', 'Pending', 'Cancelled'
   )
   OR order_id IN (
       SELECT order_id
       FROM raw_orders
       GROUP BY order_id
       HAVING COUNT(*) > 1
   );

-- Report: issue details
SELECT *
FROM data_quality_issues
ORDER BY record_id;

-- Dashboard: overall data quality
SELECT
    COUNT(*) AS total_records,
    SUM(quality_status = 'VALID') AS valid_records,
    SUM(quality_status = 'NEEDS_REVIEW') AS review_records,
    ROUND(
        SUM(quality_status = 'VALID') * 100.0 / COUNT(*),
        2
    ) AS valid_percentage
FROM cleaned_orders;
