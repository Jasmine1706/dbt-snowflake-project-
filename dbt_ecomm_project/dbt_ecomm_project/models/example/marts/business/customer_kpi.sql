{{ config(
    materialized='table'
) }}

with customer_orders as (

    select
        customer_id,
        count(distinct order_id) as total_orders,
        sum(total_order_amount) as clv
    from {{ ref('fct_orders') }}
    group by customer_id

)

select

    count(*) as total_customers,

    count(case
        when total_orders >= 1 then customer_id
    end) as active_customers,

    count(case
        when total_orders > 1 then customer_id
    end) as repeat_customers,

    round(avg(clv),2) as avg_clv

from customer_orders