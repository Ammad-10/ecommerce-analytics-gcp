{{ config(materialized='table') }}

with items as (
    select * from {{ ref('stg_order_items') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

final as (
    select
        oi.order_id,
        oi.order_item_id,
        oi.product_id,
        oi.seller_id,
        o.customer_id,
        cast(format_date('%Y%m%d', o.order_date) as int64) as order_date_sk,
        o.order_date,
        o.order_status,
        oi.item_price,
        oi.freight_value,
        oi.total_item_value,
        oi.shipping_limit_at
    from items oi
    left join orders o on oi.order_id = o.order_id
)

select * from final
