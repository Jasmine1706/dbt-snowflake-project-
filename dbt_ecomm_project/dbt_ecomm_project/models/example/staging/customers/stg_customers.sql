select
        trim(customer_id) as customer_id,
        trim(first_name) as first_name,
        trim(last_name) as last_name,
        lower(email) as email,
        cast(signup_date as date) as signup_date,
        trim(city) as city,
        upper(state) as state

    from {{ source('ecommerce_raw', 'ECOMM_CUSTOMERS') }}

