-- branch_id alinmadi: satirlarin yaklasik %75'inde bos
select
    safe_cast(transaction_id as int64)   as transaction_id,
    safe_cast(customer_id as int64)      as customer_id,
    safe_cast(transaction_date as date)  as transaction_date,
    trim(transaction_type)               as transaction_type,
    trim(transaction_mode)               as transaction_mode,
    safe_cast(amount as numeric)         as amount,
    trim(category)                       as category,
    trim(status)                         as status
from {{ source('raw', 'transactions') }}
