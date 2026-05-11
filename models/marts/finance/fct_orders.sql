{{ config(materialized='table') }}

with orders as (
    select * from {{ ref('stg_orders') }}
),

items as (
    select
        order_id,
        sum(item_price) as items_total,
        sum(freight_value) as freight_total,
        count(*) as item_count
    from {{ ref('stg_order_items') }}
    group by order_id
),

payments as (
    select
        order_id,
        sum(payment_amount) as payment_total,
        string_agg(distinct payment_type) as payment_types
    from {{ ref('stg_payments') }}
    group by order_id
),

reviews as (
    select
        order_id,
        avg(review_score) as avg_review_score
    from {{ ref('stg_reviews') }}
    group by order_id
),

final as (
    select
        o.order_id,
        o.customer_id,
        cast(format_date('%Y%m%d', o.order_date) as int64) as order_date_sk,
        o.order_date,
        o.order_year,
        o.order_month,
        o.order_status,
        o.delivery_days,
        o.is_late_delivery,
        coalesce(i.items_total, 0) as items_total,
        coalesce(i.freight_total, 0) as freight_total,
        coalesce(i.item_count, 0) as item_count,
        coalesce(p.payment_total, 0) as payment_total,
        p.payment_types,
        r.avg_review_score
    from orders o
    left join items i on o.order_id = i.order_id
    left join payments p on o.order_id = p.order_id
    left join reviews r on o.order_id = r.order_id
)

select * from final
