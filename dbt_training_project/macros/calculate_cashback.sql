{% macro calculate_cashback(category_col, amount_col) %}
    round(
        case
            when {{ category_col }} = 'Travel'  then {{ amount_col }} * 0.05  -- 5% cashback
            when {{ category_col }} = 'Food'    then {{ amount_col }} * 0.03  -- 3% cashback
            when {{ category_col }} = 'Grocery' then {{ amount_col }} * 0.02  -- 2% cashback
            else 0
        end, 2
    )
{% endmacro %}

{% macro clean_name(column_name) %}
   upper(trim({{ column_name }}))
{% endmacro %}