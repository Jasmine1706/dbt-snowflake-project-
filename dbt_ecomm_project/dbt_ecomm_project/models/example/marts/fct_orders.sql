{{ config(
    materialized='table'
) }}

{% set active_status = 'completed' %}
select

    order_id,
    customer_id,
    order_date,

    sum(sales_amount) as total_order_amount,

    count(product_id) as total_items

from {{ ref('int_order_details') }}

where status = '{{ active_status }}'

group by
    order_id,
    customer_id,
    order_date