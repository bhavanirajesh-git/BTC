{% macro convert_to_usd(column_name) %}
    -- Assuming a fixed conversion rate for simplicity, you can replace this with a dynamic rate if needed
   
    {{ column_name }} * (select price from 
    {{ ref('btc_usd_max') }}
    where to_date(replace(snapped_at,'UTC',''))= current_date())
{% endmacro %}