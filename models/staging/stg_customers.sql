-- Kisisel bilgiler (ad, telefon, e-posta, adres, PAN, Aadhaar, hesap no) bilerek alinmadi
select
    safe_cast(customer_id as int64)        as customer_id,
    trim(gender)                           as gender,
    safe_cast(age as int64)                as age,
    trim(marital_status)                   as marital_status,
    trim(education)                        as education,
    trim(city)                             as city,
    trim(state)                            as state,
    trim(zone)                             as zone,
    trim(employment_type)                  as employment_type,
    trim(occupation)                       as occupation,
    safe_cast(annual_income as numeric)    as annual_income,
    trim(account_type)                     as account_type,
    safe_cast(account_open_date as date)   as account_open_date,
    trim(kyc_status)                       as kyc_status,
    safe_cast(is_active as bool)           as is_active,
    trim(customer_segment)                 as customer_segment
from {{ source('raw', 'customers') }}
