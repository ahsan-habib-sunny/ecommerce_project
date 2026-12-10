{{ config(materialized='table') }}

select
    cast(order_id as string) as order_id,
    cast(order_date as date) as order_date
from {{ ref('fact_orders') }}
where order_id is not null