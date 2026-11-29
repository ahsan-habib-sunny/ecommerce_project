{{ config(materialized = 'view') }}

select
    try_cast(id as bigint) as customer_id,
    trim(first_name) as first_name,
    trim(last_name) as last_name,
    trim(city) as city,
    trim(country) as country,
    source_file,
    ingested_at
from {{ source('bronze', 'customers_raw') }}