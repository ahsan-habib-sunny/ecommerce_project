CREATE TABLE IF NOT EXISTS ecommerce_dev.ops.order_run_files (
    run_id BIGINT,
    source_file STRING
)
USING DELTA;

MERGE INTO ecommerce_dev.ops.order_run_files AS captured
USING (
    SELECT DISTINCT
        CAST(:run_id AS BIGINT) AS run_id,
        staged.source_file
    FROM ecommerce_dev.silver.stg_orders AS staged
    WHERE staged.source_file IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM ecommerce_dev.ops.orders_processed_files AS processed
          WHERE processed.source_file = staged.source_file
      )
) AS pending
ON captured.run_id = pending.run_id
AND captured.source_file = pending.source_file
WHEN NOT MATCHED THEN
    INSERT (run_id, source_file)
    VALUES (pending.run_id, pending.source_file);