-- Fact model: Orders
-- Final fact table joining orders with aggregated line item data.
-- Author: Meghank Jubur

SELECT
    orders.order_key,
    orders.customer_key,
    orders.status_code,
    orders.total_price,
    orders.order_date,
    orders.order_priority,
    order_items_summary.line_item_count,
    order_items_summary.gross_item_sales_amount,
    order_items_summary.item_discount_amount,
    order_items_summary.avg_discount_rate
FROM
    {{ ref('stg_tpch_orders') }} AS orders
JOIN
    {{ ref('int_order_item_summary') }} AS order_items_summary
    ON orders.order_key = order_items_summary.order_key
ORDER BY
    orders.order_date
