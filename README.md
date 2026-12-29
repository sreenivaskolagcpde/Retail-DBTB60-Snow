# Retail medallion project (dbt + Snowflake)

Flow: seeds (raw) -> bronze (views) -> silver (clean, dedupe, incremental) -> snapshot (SCD2) -> gold (star schema + daily sales)

## Run
1. dbt build
2. Run snowflake/01_validate.sql in Snowflake
3. Run snowflake/02_day2_changes.sql once
4. dbt build --exclude resource_type:seed   (seeding again would overwrite the day 2 changes)
5. Run snowflake/03_validate_day2.sql

## Expected
| Check | Day 1 | Day 2 |
|---|---|---|
| slv_orders rows | 5 | 6 |
| fct_sales rows | 7 | 8 |
| total completed revenue | 64700 | 67300 |
| snapshot rows for customer 1 | 1 | 2 |

One warning (warn_rejected_items) is expected: the raw data has one item with quantity 0.
