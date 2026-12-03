CREATE TABLE IF NOT EXISTS ecommerce_dev.ops.order_run_audit (
    run_id BIGINT,
    captured_file_count BIGINT,
    checkpointed_file_count BIGINT,
    recorded_at TIMESTAMP
)
USING DELTA;

MERGE INTO ecommerce_dev.ops.order_run_audit AS audit
USING (
    SELECT
        CAST(:run_id AS BIGINT) AS run_id,
        COUNT(DISTINCT captured.source_file) AS captured_file_count,
        COUNT(DISTINCT processed.source_file) AS checkpointed_file_count,
        CURRENT_TIMESTAMP() AS recorded_at
    FROM ecommerce_dev.ops.order_run_files AS captured
    LEFT JOIN ecommerce_dev.ops.orders_processed_files AS processed
        ON processed.source_file = captured.source_file
    WHERE captured.run_id = CAST(:run_id AS BIGINT)
) AS summary
ON audit.run_id = summary.run_id
WHEN NOT MATCHED THEN INSERT (
    run_id,
    captured_file_count,
    checkpointed_file_count,
    recorded_at
)
VALUES (
    summary.run_id,
    summary.captured_file_count,
    summary.checkpointed_file_count,
    summary.recorded_at
);