select
    *,
    case
        when age is null then 'Bilinmiyor'
        when age < 30 then '1) 30 alti'
        when age < 60 then '2) 30-59'
        else '3) 60 ve uzeri'
    end as age_group
from {{ ref('stg_customers') }}
