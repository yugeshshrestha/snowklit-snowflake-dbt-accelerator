with source as (
    select * from {{ source('raw_source', 'customers') }}
),
cte1 as (
    select
        id as customer_id,
        first_name,
        last_name,
        email
    from source
)
select * from cte1