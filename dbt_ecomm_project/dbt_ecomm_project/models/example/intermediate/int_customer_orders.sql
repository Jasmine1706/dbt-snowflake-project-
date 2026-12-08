select 
    customer_id,
    first_name || ' ' || last_name as customer_name,

    count(distinct order_id) as total_orders,

    sum(sales_amount) as total_revenue,

    avg(sales_amount) as avg_order_value,

    min(order_date) as first_order_date,

    max(order_date) as last_order_date,

    count(distinct category) as categories_purchased

from {{ ref('int_order_details') }}

where status = 'completed'

group by
    customer_id,
    customer_name