select
    customer_id,
    trim(customer_name) as customer_name,
    coalesce(lower(trim(email)), 'unknown') as email,
    city,
    updated_at
from {{ ref('brz_customers') }}
qualify row_number() over (partition by customer_id order by updated_at desc) = 1
