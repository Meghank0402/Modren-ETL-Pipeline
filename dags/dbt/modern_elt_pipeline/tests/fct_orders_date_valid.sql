-- Singular test: Validate order dates are within an acceptable range.
-- Fails if any order_date is in the future or before 1990-01-01.
-- Author: Meghank Jubur

SELECT *
FROM {{ ref('fct_orders') }}
WHERE
    DATE(order_date) > CURRENT_DATE()
    OR DATE(order_date) < DATE('1990-01-01')
