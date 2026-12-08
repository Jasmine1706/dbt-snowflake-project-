select
    p.passenger_id,
    p.full_name,
    p.city,
    count(b.booking_id) as total_completed_bookings,
    coalesce(sum(b.qty), 0) as total_tickets_issued,
    coalesce(sum(b.ticket_fare), 0) as total_paid_inr
from {{ source('dummy6', 'PASSENGERS') }} p
left join {{ ref('flight_bookings') }} b
    on p.passenger_id = b.passenger_id
    and b.booking_status = 'Completed'
group by
    p.passenger_id,
    p.full_name,
    p.city