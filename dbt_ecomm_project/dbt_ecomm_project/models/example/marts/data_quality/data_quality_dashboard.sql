with audit_checks as (

    select
        'Null Check' as audit_check,
        count(*) as failed_records
    from {{ ref('stg_customers') }}
    where customer_id is null

    union all

    select
        'Duplicate Check',
        count(*) - count(distinct customer_id)
    from {{ ref('stg_customers') }}

    union all

    select
        'Referential Integrity',
        count(*)
    from {{ ref('stg_orders') }} o
    left join {{ ref('stg_customers') }} c
        on o.customer_id = c.customer_id
    where c.customer_id is null

)

select

    audit_check,

    failed_records,

    iff(
        failed_records = 0,
        'PASS',
        'FAIL'
    ) as status

from audit_checks