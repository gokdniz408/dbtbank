-- Bos onay tutari hata degil: reddedilen ve bekleyen basvurular. 0 yazilmaz.
select
    safe_cast(application_id as int64)              as application_id,
    safe_cast(customer_id as int64)                 as customer_id,
    trim(loan_type_name)                            as loan_type_name,
    safe_cast(application_date as date)             as application_date,
    safe_cast(disbursement_date as date)            as disbursement_date,
    safe_cast(loan_amount_requested as numeric)     as loan_amount_requested,
    safe_cast(loan_amount_approved as numeric)      as loan_amount_approved,
    safe_cast(tenure_months as int64)               as tenure_months,
    safe_cast(interest_rate_pct as numeric)         as interest_rate_pct,
    safe_cast(processing_fee as numeric)            as processing_fee,
    safe_cast(emi_amount as numeric)                as emi_amount,
    trim(status)                                    as status,
    nullif(trim(rejection_reason), '')              as rejection_reason,
    trim(purpose)                                   as purpose,
    nullif(trim(collateral_type), '')               as collateral_type,
    safe_cast(credit_score_at_application as int64) as credit_score
from {{ source('raw', 'loan_applications') }}
