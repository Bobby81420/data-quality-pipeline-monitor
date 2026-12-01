
USE data_quality_monitor;

-- Rebuild the cleaned table from raw source data
TRUNCATE TABLE cleaned_orders;

INSERT INTO cleaned_orders (
    record_id,
    order_id,
    customer_name,
    order_date,
    order_amount,
    order_status,
    quality_status
)
WITH checked_orders AS (
    SELECT
        *,
        COUNT(*) OVER (
            PARTITION BY order_id
        ) AS id_count
    FROM raw_orders
)
SELECT
    record_id,
    order_id,
    customer_name,
    order_date,
    order_amount,
    order_status,
    CASE
        WHEN id_count > 1
          OR customer_name IS NULL
          OR order_amount < 0
          OR order_status NOT IN (
              'Delivered', 'Pending', 'Cancelled'
          )
        THEN 'NEEDS_REVIEW'
        ELSE 'VALID'
    END AS quality_status
FROM checked_orders;
