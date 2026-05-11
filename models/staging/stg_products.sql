with products as (
    select * from {{ source('olist_raw', 'products') }}
),

translation as (
    select * from {{ source('olist_raw', 'product_category_translation') }}
),

joined as (
    select
        p.product_id,
        coalesce(t.string_field_1, p.product_category_name) as category_name,
        p.product_category_name as category_name_pt,
        safe_cast(p.product_name_lenght as int64) as name_length,
        safe_cast(p.product_description_lenght as int64) as description_length,
        safe_cast(p.product_photos_qty as int64) as photos_count,
        safe_cast(p.product_weight_g as numeric) as weight_grams,
        safe_cast(p.product_length_cm as numeric) as length_cm,
        safe_cast(p.product_height_cm as numeric) as height_cm,
        safe_cast(p.product_width_cm as numeric) as width_cm
    from products p
    left join translation t
        on p.product_category_name = t.string_field_0
    where p.product_id is not null
)

select * from joined
