select
        trim(order_item_id) as order_item_id,
        trim(order_id) as order_id,
        trim(product_id) as product_id,
        cast(quantity as integer) as quantity,
        cast(item_price as numeric(10,2)) as item_price

     from {{ source('ecommerce_raw', 'ECOMM_ORDER_ITEMS') }}

