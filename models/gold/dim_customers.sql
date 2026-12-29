select customer_id, customer_name, email, city, dbt_valid_from as valid_from
from {{ ref('snap_customers') }}
where dbt_valid_to is null
