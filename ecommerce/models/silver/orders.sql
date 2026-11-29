{{ config(
    materialized = 'incremental',
    incremental_strategy = 'merge',
    unique_key = 'order_id',
    file_format = 'delta'
) }}

with latest_orders as (

    select
        order_id,
        customer_id,
        product_id,
        quantity,
        amount,
        order_date,
        source_file,
        ingested_at,
        order_version
    from {{ ref('stg_orders') }} as staged

    {% if is_incremental() %}
    where not exists (
        select 1
        from {{ source('ops', 'orders_processed_files') }} as processed
        where processed.source_file = staged.source_file
    )
    {% endif %}

    qualify row_number() over (
        partition by order_id
        order by order_version desc, ingested_at asc, source_file asc
    ) = 1
)

select incoming.*
from latest_orders as incoming

{% if is_incremental() %}
left join {{ this }} as existing
    on incoming.order_id = existing.order_id
{% endif %}

where not exists (
    select 1
    from {{ source('bronze', 'order_delete_events_raw') }} as deleted
    where try_cast(deleted.order_id as bigint) = incoming.order_id
      and upper(trim(deleted.operation)) = 'DELETE'
      and try_cast(deleted.order_version as bigint) >= incoming.order_version
)

{% if is_incremental() %}
and (
    existing.order_id is null
    or incoming.order_version > existing.order_version
)
{% endif %}