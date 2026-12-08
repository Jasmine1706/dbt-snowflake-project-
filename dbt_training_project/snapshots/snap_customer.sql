{% snapshot snap_customers_new %}

{{
    config(
      target_database='TRAINING_DB',
      target_schema='SNAPSHOT',
      unique_key='customer_id',
      strategy='check',
      check_cols=['customer_name','city']
    )
}}
 
select
    customer_id,
    customer_name,
    city
from {{ ref('customer_source') }}
 

{% endsnapshot %}