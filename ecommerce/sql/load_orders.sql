-- Original orders CSVs have no version column, so use the string '1'.
COPY INTO ecommerce_dev.bronze.orders_raw
FROM (
    SELECT
        id,
        customer_id,
        product_id,
        quantity,
        amount,
        order_date,
        _metadata.file_path AS source_file,
        current_timestamp() AS ingested_at,
        '1' AS order_version
    FROM '/Volumes/ecommerce_dev/landing/source_files/orders/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'false');

-- Versioned orders CSVs supply their own order_version.
COPY INTO ecommerce_dev.bronze.orders_raw
FROM (
    SELECT
        id,
        customer_id,
        product_id,
        quantity,
        amount,
        order_date,
        _metadata.file_path AS source_file,
        current_timestamp() AS ingested_at,
        order_version
    FROM '/Volumes/ecommerce_dev/landing/source_files/orders_v2/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'false');