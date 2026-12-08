{{ config(
    materialized='table'
) }}

select

    dp.product_name,

    dp.category,

    sum(fs.sales_amount) as revenue,

    sum(fs.quantity) as units_sold

from {{ ref('fct_sales') }} fs

join {{ ref('dim_products') }} dp
    on fs.product_id = dp.product_id

group by
    dp.product_name,
    dp.category