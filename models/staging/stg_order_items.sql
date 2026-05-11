with source as (
    select * from {{ source('olist_raw', 'order_items') }}
),

renamed as (
    select
        order_id,
        order_item_id,
        product_id,
        seller_id,
        safe_cast(shipping_limit_date as timestamp) as shipping_limit_at,
        safe_cast(price as numeric) as item_price,
        safe_cast(freight_value as numeric) as freight_value,
        safe_cast(price as numeric) + safe_cast(freight_value as numeric) as total_item_value
    from source
    where order_id is not null
)

select * from renamed
