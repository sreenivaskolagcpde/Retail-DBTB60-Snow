select
    i.order_item_id,
    o.order_id,
    o.order_date,
    o.status,
    o.customer_id,
    i.product_id,
    i.quantity,
    p.unit_price,
    i.quantity * p.unit_price as sales_amount
from {{ ref('slv_order_items') }} i
join {{ ref('slv_orders') }} o on i.order_id = o.order_id
join {{ ref('slv_products') }} p on i.product_id = p.product_id
