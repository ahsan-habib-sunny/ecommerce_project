{{ config(materialized='table', file_format='delta') }}

select
    product_id,
    product_name,
    price,
    updated_at,
    source_file,
    ingested_at
from {{ ref('stg_products') }}
qualify row_number() over (
    partition by product_id
    order by updated_at desc
) = 1