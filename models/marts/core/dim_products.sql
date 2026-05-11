{{ config(materialized='table') }}

with products as (
    select * from {{ ref('stg_products') }}
),

product_sales as (
    select
        product_id,
        count(distinct order_id) as total_orders_count,
        sum(item_price) as total_revenue,
        avg(item_price) as avg_price
    from {{ ref('stg_order_items') }}
    group by product_id
),

final as (
    select
        p.product_id,
        p.category_name,
        p.category_name_pt,
        p.name_length,
        p.description_length,
        p.photos_count,
        p.weight_grams,
        p.length_cm,
        p.height_cm,
        p.width_cm,
        coalesce(ps.total_orders_count, 0) as total_orders_count,
        coalesce(ps.total_revenue, 0) as total_revenue,
        coalesce(ps.avg_price, 0) as avg_price
    from products p
    left join product_sales ps on p.product_id = ps.product_id
)

select * from final
