select o.order_id,
    o.order_date,
    o.status,

    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    c.state,

    oi.order_item_id,
    oi.product_id,

    p.product_name,
    p.category,

    oi.quantity,
    oi.item_price,

    (oi.quantity * oi.item_price) as sales_amount,

    pay.payment_id,
    pay.payment_method,
    pay.amount as payment_amount,
    pay.payment_date 


from {{ ref('stg_orders') }} o

left join {{ ref('stg_customers') }} c
    on o.customer_id = c.customer_id

inner join {{ ref('stg_order_items') }} oi
    on o.order_id = oi.order_id

left join {{ ref('stg_products') }} p
    on oi.product_id = p.product_id

left join {{ ref('stg_payments') }} pay
    on o.order_id = pay.order_id
