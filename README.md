## Ecommerce data pipeline

This project ingests orders, customers and products from CSV files using
Databricks, transforms them with dbt, and publishes sales data for reporting.

| Layer | Purpose |
| --- | --- |
| Landing | Receives the original CSV files in a Unity Catalog volume. |
| Bronze | Stores ingested records and their source file metadata. |
| Silver | Standardises the data and keeps the latest accepted order version. |
| Gold | Publishes fact_orders, customer and product dimensions, and daily sales. |
| Ops | Tracks which order files were captured and processed. |

### Run and verify

1. Run the ecommerce job in Databricks and note its run ID.
2. Check which files were captured for that run in `ecommerce_dev.ops.order_run_files`.
3. Check that the dbt build and required tests passed.
4. Verify the expected order in `ecommerce_dev.silver_gold.fact_orders`
   and check that its source file is recorded in
   `ecommerce_dev.ops.orders_processed_files`.

### Recover a failed run

1. Open the failed job run and identify the task that stopped.
2. Check whether the batch reached Bronze, whether Silver already applied
   it, and whether the file was checkpointed.
3. Fix the cause, then retry from the failed stage with the correct batch.
   If Silver already applied the batch, verify its state before replaying.
4. Verify the Gold result and confirm the checkpoint was recorded at the
   job's success boundary.

### Validate a code change

GitHub Actions parses the dbt project and lists changed and downstream
models on a pull request. To run the orders lab and its unit test against
the isolated Databricks schema, run this from the dbt project directory:

    dbt build --target ci --select "+orders_dedup_lab"
