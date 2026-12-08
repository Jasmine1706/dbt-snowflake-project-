{% set active_status = 'completed' %}

{{
    config(
        materialized='incremental'
    )
}}

select

    order_id,
    order_date,

    customer_id,
    product_id,

    quantity,

    sales_amount,

    payment_amount

from {{ ref('int_order_details') }}

where status = '{{active_status}}'

{% if is_incremental() %}

    and order_date >
        (
            select max(order_date)
            from {{ this }}
        )

{% endif %}