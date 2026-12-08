
{{ config(
  materialized='view'
) }}
SELECT
   TRANSACTION_ID,
   CUSTOMER_NAME,
   PRODUCT_CATEGORY,
   QUANTITY,
   UNIT_PRICE,
   QUANTITY * UNIT_PRICE AS TOTAL_SALE_AMOUNT,
   TRANSACTION_DATE
FROM {{source('dummy','sales_transactions')}}