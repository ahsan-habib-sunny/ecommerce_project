{{ config(materialized = 'view') }}

select
    trim(id) as order_id,
    trim(customer_id) as customer_id,
    trim(product_id)                   as product_id,
    try_cast(quantity as int)          as quantity,
    try_cast(amount as decimal(12, 2)) as amount,
    try_cast(order_date as date)       as order_date,
    source_file,
    ingested_at,
    case 
        when order_version is null then 1
        else try_cast(order_version as int)
    end as order_version
from {{source('bronze', 'orders_raw')}}