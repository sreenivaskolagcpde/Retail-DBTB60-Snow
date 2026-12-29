USE DATABASE RETAILDB60;
-- history (SCD2): customer 1 should have 2 rows
SELECT customer_id, city, dbt_valid_from, dbt_valid_to
FROM DBT_VKOLA.SNAP_CUSTOMERS WHERE customer_id = 1 ORDER BY dbt_valid_from;
-- incremental: 1003 completed, 1006 present
SELECT * FROM DBT_VKOLA_SILVER.SLV_ORDERS WHERE order_id IN (1003, 1006);
SELECT SUM(revenue) FROM DBT_VKOLA_GOLD.AGG_DAILY_SALES;
