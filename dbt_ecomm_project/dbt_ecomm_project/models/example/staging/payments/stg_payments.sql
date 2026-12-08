select
        trim(payment_id) as payment_id,
        trim(order_id) as order_id,
        payment_method,
        cast(amount as numeric(10,2)) as amount,
        cast(payment_date as date) as payment_date

    from {{ source('ecommerce_raw', 'ECOMM_PAYMENTS') }}
