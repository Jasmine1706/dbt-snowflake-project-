with total_shipped as (
    select
        sku_id,
        sum(shipped_qty) as units_shipped
    from {{ ref('orders_shipments') }}
    group by sku_id
)


select
    s.sku_id,
    w.product_name,
    w.available_stock,
    s.units_shipped
from total_shipped s
join {{ source('dummy6', 'WAREHOUSE_STOCK') }} w
    on s.sku_id = w.sku_id
where s.units_shipped > w.available_stock