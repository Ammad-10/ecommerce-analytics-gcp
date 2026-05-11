with source as (
    select * from {{ source('olist_raw', 'orders') }}
),

renamed as (
    select
        order_id,
        customer_id,
        order_status,
        safe_cast(order_purchase_timestamp as timestamp) as order_purchased_at,
        safe_cast(order_approved_at as timestamp) as order_approved_at,
        safe_cast(order_delivered_carrier_date as timestamp) as carrier_delivered_at,
        safe_cast(order_delivered_customer_date as timestamp) as customer_delivered_at,
        safe_cast(order_estimated_delivery_date as timestamp) as estimated_delivery_at,

        date(safe_cast(order_purchase_timestamp as timestamp)) as order_date,
        extract(year from safe_cast(order_purchase_timestamp as timestamp)) as order_year,
        extract(month from safe_cast(order_purchase_timestamp as timestamp)) as order_month,
        extract(dayofweek from safe_cast(order_purchase_timestamp as timestamp)) as order_day_of_week,

        timestamp_diff(
            safe_cast(order_delivered_customer_date as timestamp),
            safe_cast(order_purchase_timestamp as timestamp),
            day
        ) as delivery_days,

        case
            when safe_cast(order_delivered_customer_date as timestamp) > safe_cast(order_estimated_delivery_date as timestamp) then true
            else false
        end as is_late_delivery
    from source
    where order_id is not null
)

select * from renamed
