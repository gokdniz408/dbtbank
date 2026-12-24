-- Her kredi icin tek satir: istatistiksel analiz bu tabloyla yapilir
with odeme as (
    select
        application_id,
        count(*)        as installment_count,
        avg(is_late)    as late_ratio,
        max(is_missed)  as has_missed
    from {{ ref('fct_loan_payments') }}
    group by application_id
)

select
    odeme.*,
    b.customer_id,
    b.loan_type_name,
    b.credit_score,
    b.credit_score_group,
    b.interest_rate_pct,
    b.interest_rate_group,
    b.tenure_months,
    b.loan_amount_approved,
    b.loan_to_income,
    b.emi_to_income,
    m.age,
    m.annual_income,
    m.zone
from odeme
inner join {{ ref('fct_loan_applications') }} as b using (application_id)
inner join {{ ref('dim_customers') }} as m on b.customer_id = m.customer_id