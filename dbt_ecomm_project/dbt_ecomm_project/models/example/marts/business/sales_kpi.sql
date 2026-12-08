{{ config(
    materialized='table'
) }}

select

   {{currency_formatter('sum(total_order_amount)')}}  as total_revenue,

   {{currency_formatter('avg(total_order_amount)')}} as avg_order_value,

    count(order_id) as total_orders

from {{ ref('fct_orders') }}