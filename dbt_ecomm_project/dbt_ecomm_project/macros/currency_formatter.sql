{% macro currency_formatter(column_name) %}

    concat('$', round({{ column_name }}, 2))

{% endmacro %}