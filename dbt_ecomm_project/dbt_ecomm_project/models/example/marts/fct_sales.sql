{% set active_status = 'completed' %}
{{ config(
    materialized='table'
) }}


select

   {{dbt_utils.generate_surrogate_key(['order_id','product_id'])}} as sales_key,

    order_id,
    order_date,

    customer_id,
    product_id,

    quantity,

    sales_amount,

    payment_amount

from {{ ref('int_order_details') }}

where status = '{{ active_status }}'

