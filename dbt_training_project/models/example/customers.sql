select
    customer_id,
    {{ clean_name('customer_name') }} as customer_name_clean,
    country_code
from {{ source('dummy2', 'CUSTOMERS') }}