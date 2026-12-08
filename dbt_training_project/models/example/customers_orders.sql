{{ config(
   materialized='table',
   contract={
     "enforced": true
   }
) }}
SELECT
   c.customer_id,
   c.customer_name,
   COUNT(o.order_id) AS total_orders,
   SUM(o.order_amount) AS total_revenue,
   MAX(o.order_date) AS last_order_date
FROM {{ ref('customers_new') }} c
LEFT JOIN {{ ref('orders') }} o
   ON c.customer_id = o.customer_id
GROUP BY
   c.customer_id,
   c.customer_name