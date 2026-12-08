{{ config(
    materialized='table'
) }}

with monthly_category_revenue as (

    select

        date_trunc('month', fs.order_date) as revenue_month,

        dp.category,

        sum(fs.sales_amount) as revenue

    from {{ ref('fct_sales') }} fs

    join {{ ref('dim_products') }} dp
        on fs.product_id = dp.product_id

    group by 1,2

),

growth as (

    select

        revenue_month,

        category,

        revenue,

        lag(revenue) over (
            partition by category
            order by revenue_month
        ) as previous_month_revenue

    from monthly_category_revenue

)

select

    revenue_month,

    category,

    revenue,

    previous_month_revenue,

    round(
        (
            revenue - previous_month_revenue
        ) / nullif(previous_month_revenue,0) * 100,
        2
    ) as category_growth_pct

from growth