{{ config(materialized='incremental', unique_key='order_id') }}

select order_id, customer_id, order_date, lower(status) as status, updated_at
from {{ ref('brz_orders') }}
{% if is_incremental() %}
where updated_at > (select max(updated_at) from {{ this }})
{% endif %}
qualify row_number() over (partition by order_id order by updated_at desc) = 1
