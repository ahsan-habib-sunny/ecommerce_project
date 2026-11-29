COPY INTO ecommerce_dev.bronze.customers_raw
FROM (
    SELECT
        id,
        first_name,
        last_name,
        city,
        country,
        _metadata.file_path AS source_file,
        current_timestamp() AS ingested_at
    FROM '/Volumes/ecommerce_dev/landing/source_files/customers/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true');