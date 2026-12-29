select
    order_date,
    count(distinct order_id) as orders,
    sum(sales_amount) as revenue
from {{ ref('fct_sales') }}
where status = 'completed'
group by order_date
