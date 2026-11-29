{{ config(materialized='table', file_format='delta', schema='gold') }}

select
    product_id,
    product_name,
    price as current_catalogue_price
from {{ ref('products') }}