select
    booking_id,
    passenger_id,
    booking_status,
    qty,
    ticket_fare,
    (qty * 4500.00) as expected_fare
from {{ ref('flight_bookings') }}
where flight_code = '6E-502'
  and booking_status = 'Completed'
  and ticket_fare != (qty * 4500.00)