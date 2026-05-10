-- Intermediate model: Order Items with discount amounts
-- Joins orders and line items; computes net discount per line item.
-- Author: Meghank Jubur

SELECT
    line_item.order_item_key,
    line_item.part_key,
    line_item.line_number,
    line_item.quantity,
    line_item.extended_price,
    line_item.discount_rate,
    line_item.tax_rate,
    line_item.return_flag,
    orders.order_key,
    orders.customer_key,
    orders.order_date,
    orders.order_priority,
    {{ net_discount_amount('line_item.extended_price', 'line_item.discount_rate') }} AS item_discount_amount
FROM
    {{ ref('stg_tpch_orders') }} AS orders
JOIN
    {{ ref('stg_tpch_line_items') }} AS line_item
    ON orders.order_key = line_item.order_key
ORDER BY
    orders.order_date
