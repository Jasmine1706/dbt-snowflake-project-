with staging_total as (
    select coalesce(sum(ticket_fare), 0) as total_fare
    from {{ ref('flight_bookings') }}
    where booking_status = 'Completed'
),

summary_total as (
    select coalesce(sum(total_paid_inr), 0) as total_fare
    from {{ ref('flight_booking_summary') }}
)

select
    staging_total.total_fare as staging_revenue,
    summary_total.total_fare as summary_revenue
from staging_total
cross join summary_total
where staging_total.total_fare != summary_total.total_fare