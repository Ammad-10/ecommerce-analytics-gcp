with source as (
    select * from {{ source('olist_raw', 'reviews') }}
),

renamed as (
    select
        review_id,
        order_id,
        safe_cast(review_score as int64) as review_score,
        review_comment_title,
        review_comment_message,
        safe_cast(review_creation_date as timestamp) as review_created_at,
        safe_cast(review_answer_timestamp as timestamp) as review_answered_at
    from source
    where review_id is not null
)

select * from renamed
