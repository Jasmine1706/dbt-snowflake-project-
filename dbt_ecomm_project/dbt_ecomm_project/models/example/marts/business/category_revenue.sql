{{ config(
    materialized='table'
) }}

select

    category,

    sum(sales_amount) as category_revenue

from {{ ref('fct_sales') }} fs

join {{ ref('dim_products') }} dp
    on fs.product_id = dp.product_id

group by category