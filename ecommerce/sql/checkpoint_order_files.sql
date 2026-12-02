-- 1. Read the files captured for this exact run.
MERGE INTO ecommerce_dev.ops.orders_processed_files AS processed
USING (
    SELECT DISTINCT source_file
    FROM ecommerce_dev.ops.order_run_files
    WHERE run_id = CAST(:run_id AS BIGINT)
) AS completed

-- 2. Add a completion timestamp for files without a checkpoint.
ON processed.source_file = completed.source_file
WHEN NOT MATCHED THEN
    INSERT (source_file, processed_at)
    VALUES (completed.source_file, current_timestamp());