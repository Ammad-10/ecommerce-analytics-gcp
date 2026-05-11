{{ config(materialized='table') }}

with date_spine as (
    select date_value
    from unnest(generate_date_array('2016-01-01', '2018-12-31', interval 1 day)) as date_value
),

final as (
    select
        date_value as date_day,
        cast(format_date('%Y%m%d', date_value) as int64) as date_sk,
        extract(year from date_value) as year,
        extract(quarter from date_value) as quarter,
        extract(month from date_value) as month,
        format_date('%B', date_value) as month_name,
        extract(week from date_value) as week_of_year,
        extract(dayofweek from date_value) as day_of_week,
        format_date('%A', date_value) as day_name,
        case
            when extract(dayofweek from date_value) in (1, 7) then true
            else false
        end as is_weekend
    from date_spine
)

select * from final
