-- Intermediate model: Order Item Summary
-- Aggregates line item financials per order.
-- Author: Meghank Jubur

SELECT
    order_key,
    COUNT(order_item_key)           AS line_item_count,
    SUM(extended_price)             AS gross_item_sales_amount,
    SUM(item_discount_amount)       AS item_discount_amount,
    AVG(discount_rate)              AS avg_discount_rate
FROM
    {{ ref('int_order_items') }}
GROUP BY
    order_key
