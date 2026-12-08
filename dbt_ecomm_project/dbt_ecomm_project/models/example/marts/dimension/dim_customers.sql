
with customers as (

    select *
    from {{ ref('stg_customers') }}

),

regions as (

    select *
    from {{ ref('state_region_mapping') }}

)

select

    {{generate_surrogate_key(['customer_id'])}} as customer_key,
    
    c.customer_id,

    c.first_name || ' ' || c.last_name as customer_name,

    c.city,

    c.state,

    coalesce(r.region,'Unknown') as region,

    c.signup_date

from customers c

left join regions r
    on c.state = r.state



