with source as (
    select * from {{ source('olist_raw', 'payments') }}
),

renamed as (
    select
        order_id,
        safe_cast(payment_sequential as int64) as payment_sequential,
        payment_type,
        safe_cast(payment_installments as int64) as installments,
        safe_cast(payment_value as numeric) as payment_amount
    from source
    where order_id is not null
)

select * from renamed
