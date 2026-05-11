with source as (
    select * from {{ source('olist_raw', 'sellers') }}
),

renamed as (
    select
        seller_id,
        seller_zip_code_prefix as zip_code_prefix,
        upper(seller_city) as seller_city,
        upper(seller_state) as seller_state
    from source
    where seller_id is not null
)

select * from renamed
