select product_id, trim(product_name) as product_name, category, unit_price
from {{ ref('brz_products') }}
