select
    *,
    principal_paid + interest_paid as collected_amount,
    -- Ortalamasi gecikme oranidir (gec odenen + hic odenmeyen)
    case when payment_status in ('Late', 'Missed') then 1 else 0 end as is_late,
    case when payment_status = 'Missed' then 1 else 0 end as is_missed
from {{ ref('stg_loan_payments') }}
