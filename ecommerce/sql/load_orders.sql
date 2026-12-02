-- Original orders files have no version column. Assign version 1.
COPY INTO ecommerce_dev.bronze.orders_raw
FROM (
    SELECT
        CAST(id AS BIGINT) AS order_id,
        CAST(customer_id AS BIGINT) AS customer_id,
        CAST(product_id AS BIGINT) AS product_id,
        CAST(quantity AS INT) AS quantity,
        CAST(amount AS DECIMAL(18, 2)) AS amount,
        CAST(order_date AS DATE) AS order_date,
        _metadata.file_path AS source_file,
        current_timestamp() AS ingested_at,
        CAST(1 AS BIGINT) AS order_version
    FROM '/Volumes/ecommerce_dev/landing/source_files/orders/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true');

-- Versioned orders files supply their own order_version.
COPY INTO ecommerce_dev.bronze.orders_raw
FROM (
    SELECT
        CAST(id AS BIGINT) AS order_id,
        CAST(customer_id AS BIGINT) AS customer_id,
        CAST(product_id AS BIGINT) AS product_id,
        CAST(quantity AS INT) AS quantity,
        CAST(amount AS DECIMAL(18, 2)) AS amount,
        CAST(order_date AS DATE) AS order_date,
        _metadata.file_path AS source_file,
        current_timestamp() AS ingested_at,
        CAST(order_version AS BIGINT) AS order_version
    FROM '/Volumes/ecommerce_dev/landing/source_files/orders_v2/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true');