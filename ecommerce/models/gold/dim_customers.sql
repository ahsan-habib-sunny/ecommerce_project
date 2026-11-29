{{ config(materialized='table', file_format='delta', schema='gold') }}

select
    customer_id,
    first_name,
    last_name,
    city,
    country
from {{ ref('customers') }}