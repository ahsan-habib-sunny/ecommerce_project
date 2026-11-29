{{ config(materialized = 'table', file_format = 'delta') }}

select
    *
from {{ref('stg_customers')}}
qualify row_number() over( partition by customer_id order by ingested_at desc, source_file desc) = 1