{{ config(materialized = 'view') }}

select
    try_cast(product_id as bigint)     as product_id,
    trim(product_name)                 as product_name,
    try_cast(price as decimal(12, 2))  as price,
    try_cast(updated_at as timestamp)  as updated_at,
    source_file,
    ingested_at
from {{ source('bronze', 'products_raw') }}