-- run once, after the first successful build
USE DATABASE RETAILDB60;

UPDATE DBT_VKOLA_RAW.RAW_CUSTOMERS
SET city = 'Delhi', updated_at = '2026-12-29 09:00:00'
WHERE customer_id = 1;

UPDATE DBT_VKOLA_RAW.RAW_ORDERS
SET status = 'completed', updated_at = '2026-12-29 10:00:00'
WHERE order_id = 1003;

INSERT INTO DBT_VKOLA_RAW.RAW_ORDERS VALUES
  (1006, 2, '2026-12-29', 'completed', '2026-12-29 11:00:00');
INSERT INTO DBT_VKOLA_RAW.RAW_ORDER_ITEMS VALUES (9, 1006, 102, 3);
