-- passes when no rows are returned
select * from {{ ref('fct_sales') }} where sales_amount <= 0
