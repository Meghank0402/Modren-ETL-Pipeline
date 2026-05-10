-- Staging model: TPCH Orders
-- Selects and renames raw order columns for downstream use.
-- Author: Meghank Jubur

SELECT
    o_orderkey      AS order_key,
    o_custkey       AS customer_key,
    o_orderstatus   AS status_code,
    o_totalprice    AS total_price,
    o_orderdate     AS order_date,
    o_orderpriority AS order_priority
FROM
    {{ source('tpch', 'orders') }}
