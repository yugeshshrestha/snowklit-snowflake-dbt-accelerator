with source as (
    select * from {{ source('raw_source', 'orders') }}
),
cte1 as (
    select
        id as order_id,
        customer_id,
        order_date,
        status,
        -- Force casting for downstream consistency
        cast(amount as decimal(10,2)) as amount_usd
    from source
)
select * from cte1