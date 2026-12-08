select txn.user_id,
    usr.user_name,
    txn.txn_date,
    sum(txn.amount_inr) as total_txn_amt
from {{ ref('upi_transactions_details') }} as txn
left join  {{ source('dummy6', 'WALLET_USERS') }} as usr on usr.user_id = txn.user_id 
where txn.txn_status = 'Success'
group by
    txn.user_id,
    usr.user_name,
    txn.txn_date
having sum(txn.amount_inr) > 100000