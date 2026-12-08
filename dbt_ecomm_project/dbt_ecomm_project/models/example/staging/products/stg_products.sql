

    select
        trim(product_id) as product_id,
        trim(product_name) as product_name,
        trim(category) as category,
        cast(price as numeric(10,2)) as price

    from {{ source('ecommerce_raw', 'ECOMM_PRODUCTS') }}

