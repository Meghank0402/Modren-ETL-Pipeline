-- Singular test: Validate that no order has a positive discount amount.
-- Discounts should always be zero or negative values.
-- Author: Meghank Jubur

SELECT *
FROM {{ ref('fct_orders') }}
WHERE item_discount_amount > 0
