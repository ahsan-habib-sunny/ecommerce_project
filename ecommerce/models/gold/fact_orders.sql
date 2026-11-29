{{ config(materialized='table', file_format='delta', schema='gold') }}

select
    o.order_id,
    o.order_date,
    o.customer_id,
    o.product_id,
    o.quantity,
    o.amount as order_amount,
    h.city as customer_city_at_order
from {{ ref('orders') }} as o
left join {{ref('customers_snapshot')}} as h
    on o.customer_id = h.customer_id
    and cast(o.order_date as timestamp) >= h.dbt_valid_from
   and (
       cast(o.order_date as timestamp) < h.dbt_valid_to
       or h.dbt_valid_to is null
   )
