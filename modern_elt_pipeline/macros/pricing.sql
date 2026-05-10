{# 
    Macro: net_discount_amount
    Calculates the net discount applied to a line item.
    Returns a negative value representing the discount deducted from extended price.
    Author: Meghank Jubur
#}
{% macro net_discount_amount(extended_price, discount_rate, scale=2) %}
    (-1 * {{ extended_price }} * {{ discount_rate }})::numeric(16, {{ scale }})
{% endmacro %}
