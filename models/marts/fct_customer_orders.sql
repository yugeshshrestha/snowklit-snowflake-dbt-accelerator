with customers as (
    -- Assuming you created a stg_customers model
    select * from {{ ref('stg_customers') }}
),
order_summary as (
    select * from {{ ref('int_order_summary') }}
)
select
    c.customer_id,
    c.customer_name,
    s.first_order_date,
    s.last_order_date,
    s.total_orders,
    s.lifetime_value
from customers c
left join order_summary s on c.customer_id = s.customer_id