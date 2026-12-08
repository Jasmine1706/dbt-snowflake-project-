{{ config(
    materialized='table'
) }}

select

    date_trunc('month', order_date) as revenue_month,

    sum(sales_amount) as revenue,

    count(distinct order_id) as total_orders

from {{ ref('fct_sales') }}

group by 1

order by 1