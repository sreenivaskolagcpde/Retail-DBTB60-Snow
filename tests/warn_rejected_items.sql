-- shows bad source rows removed in silver (warning only)
{{ config(severity='warn') }}
select * from {{ ref('brz_order_items') }} where quantity <= 0
