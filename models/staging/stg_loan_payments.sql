-- Bos payment_date hata degil: hic odenmemis (Missed) taksitler
select
    safe_cast(payment_id as int64)            as payment_id,
    safe_cast(application_id as int64)        as application_id,
    safe_cast(customer_id as int64)           as customer_id,
    safe_cast(payment_number as int64)        as payment_number,
    safe_cast(due_date as date)               as due_date,
    safe_cast(payment_date as date)           as payment_date,
    safe_cast(emi_amount as numeric)          as emi_amount,
    safe_cast(principal_paid as numeric)      as principal_paid,
    safe_cast(interest_paid as numeric)       as interest_paid,
    safe_cast(penalty_amount as numeric)      as penalty_amount,
    trim(payment_status)                      as payment_status,
    safe_cast(days_late as int64)             as days_late,
    safe_cast(outstanding_balance as numeric) as outstanding_balance
from {{ source('raw', 'loan_payments') }}
