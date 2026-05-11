{{ config(materialized='table') }}

with sellers as (
    select * from {{ ref('stg_sellers') }}
),

seller_metrics as (
    select
        oi.seller_id,
        count(distinct oi.order_id) as total_orders,
        sum(oi.item_price) as total_revenue,
        count(distinct oi.product_id) as unique_products_sold,
        avg(case when o.is_late_delivery then 1.0 else 0.0 end) as late_delivery_rate
    from {{ ref('stg_order_items') }} oi
    left join {{ ref('stg_orders') }} o on oi.order_id = o.order_id
    group by oi.seller_id
),

final as (
    select
        s.seller_id,
        s.seller_city,
        s.seller_state,
        s.zip_code_prefix,
        coalesce(sm.total_orders, 0) as total_orders,
        coalesce(sm.total_revenue, 0) as total_revenue,
        coalesce(sm.unique_products_sold, 0) as unique_products_sold,
        round(coalesce(sm.late_delivery_rate, 0), 4) as late_delivery_rate
    from sellers s
    left join seller_metrics sm on s.seller_id = sm.seller_id
)

select * from final
