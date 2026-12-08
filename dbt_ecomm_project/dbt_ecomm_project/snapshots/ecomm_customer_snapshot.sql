{% snapshot ecomm_customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='check',
        check_cols=['city',
            'state',
            'email']
    )
}}

select

    customer_id,

    first_name,

    last_name,

    city,
    
    state,

    email,

    signup_date

from {{ ref('stg_customers') }}

{% endsnapshot %}
