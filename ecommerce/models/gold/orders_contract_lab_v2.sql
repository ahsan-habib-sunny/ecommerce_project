{{ config(materialized='view') }}

select
    order_id,
    order_date as sales_date
from {{ ref('orders_contract_lab', v=1) }}