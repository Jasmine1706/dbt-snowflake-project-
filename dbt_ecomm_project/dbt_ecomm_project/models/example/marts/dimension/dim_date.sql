{{ config(materialized='table') }}

with date_spine as (

    {{ dbt.date_spine(
         datepart="day",
         start_date="cast('2023-01-01' as date)",
         end_date="cast('2028-12-31' as date)"
    ) }}

)

select

    date_day as date_key,

    year(date_day) as year,

    quarter(date_day) as quarter,

    month(date_day) as month_number,

    monthname(date_day) as month_name,

    week(date_day) as week_number,

    day(date_day) as day_of_month,

    dayname(date_day) as day_name

from date_spine