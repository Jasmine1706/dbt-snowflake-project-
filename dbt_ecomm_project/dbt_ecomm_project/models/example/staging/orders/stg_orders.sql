select
        trim(order_id) as order_id,
        trim(customer_id) as customer_id,
        cast(order_date as date) as order_date,
        lower(trim(status)) as status


      from {{ source('ecommerce_raw', 'ECOMM_ORDERS') }}

