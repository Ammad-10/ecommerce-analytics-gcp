{{ config(materialized='table') }}

with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

customer_orders as (
    select
        customer_id,
        count(distinct order_id) as total_orders,
        min(order_purchased_at) as first_order_at,
        max(order_purchased_at) as last_order_at,
        sum(case when order_status = 'delivered' then 1 else 0 end) as delivered_orders
    from orders
    group by customer_id
),

final as (
    select
        c.customer_id,
        c.customer_unique_id,
        c.customer_city,
        c.customer_state,
        c.zip_code_prefix,
        coalesce(co.total_orders, 0) as total_orders,
        coalesce(co.delivered_orders, 0) as delivered_orders,
        co.first_order_at,
        co.last_order_at,
        case
            when co.total_orders > 1 then 'returning'
            when co.total_orders = 1 then 'one_time'
            else 'no_orders'
        end as customer_segment
    from customers c
    left join customer_orders co on c.customer_id = co.customer_id
)

select * from final
