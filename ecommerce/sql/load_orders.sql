COPY INTO ecommerce_dev.bronze.orders_raw (
    order_id, customer_id, product_id, quantity, amount,
    order_date, source_file, ingested_at, order_version
)
FROM (
    SELECT
        CAST(id AS BIGINT) as order_id,
        CAST(customer_id AS BIGINT),
        CAST(product_id AS BIGINT),
        CAST(quantity AS INT),
        CAST(amount AS DECIMAL(18, 2)),
        CAST(order_date AS DATE),
        _metadata.file_path,
        current_timestamp(),
        CAST(1 AS BIGINT)
    FROM '/Volumes/ecommerce_dev/landing/source_files/orders/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true');

COPY INTO ecommerce_dev.bronze.orders_raw (
    order_id, customer_id, product_id, quantity, amount,
    order_date, source_file, ingested_at, order_version
)
FROM (
    SELECT
        CAST(id AS BIGINT) as order_id,
        CAST(customer_id AS BIGINT),
        CAST(product_id AS BIGINT),
        CAST(quantity AS INT),
        CAST(amount AS DECIMAL(18, 2)),
        CAST(order_date AS DATE),
        _metadata.file_path,
        current_timestamp(),
        CAST(order_version AS BIGINT)
    FROM '/Volumes/ecommerce_dev/landing/source_files/orders_v2/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true');