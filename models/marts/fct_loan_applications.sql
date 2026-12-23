select
    *,
    case
        when credit_score is null then 'Bilinmiyor'
        when credit_score < 600 then '1) 600 alti'
        when credit_score < 700 then '2) 600-699'
        when credit_score < 750 then '3) 700-749'
        else '4) 750 ve uzeri'
    end as credit_score_group,
    case
        when interest_rate_pct is null then 'Bilinmiyor'
        when interest_rate_pct <= 9 then '1) %9 ve alti'
        when interest_rate_pct <= 11 then '2) %9-11'
        when interest_rate_pct <= 13 then '3) %11-13'
        else '4) %13 ustu'
    end as interest_rate_group,
    -- 1 = onaylandi, 0 = reddedildi, bos = bekliyor. Ortalamasi onay oranidir.
    case
        when status in ('Approved', 'Disbursed', 'Closed') then 1
        when status = 'Rejected' then 0
    end as is_approved
from {{ ref('stg_loan_applications') }}
