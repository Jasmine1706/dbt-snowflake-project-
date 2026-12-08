select
    t.txn_id,
    u.user_name,
    u.upi_handle,
    m.merchant_name,
    m.category,
    t.txn_date,
    t.amount_inr,
    {{ calculate_cashback('m.category', 't.amount_inr') }} as cashback_earned_inr
from {{ ref('upi_transactions_details') }} t
left join {{ source('dummy6', 'WALLET_USERS') }} u
    on t.user_id = u.user_id
left join {{ source('dummy6', 'MERCHANTS') }} m
    on t.merchant_id = m.merchant_id
where t.txn_status = 'Success'