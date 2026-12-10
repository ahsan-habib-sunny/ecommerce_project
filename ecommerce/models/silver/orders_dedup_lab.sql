{{ config(materialized='view') }}

select
    staged.order_id,
    staged.order_version,
    staged.amount
from {{ ref('stg_orders') }} as staged
qualify row_number() over (
    partition by staged.order_id
    order by
        staged.order_version desc,
        staged.ingested_at asc,
        staged.source_file asc
) = 1