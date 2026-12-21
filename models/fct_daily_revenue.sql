{{ config(materialized='table') }}

with orders as (
    select * from {{ ref('stg_orders') }}
    where order_date >= '{{ env_var("DBT_START_DATE", "2018-01-01") }}'
),

payments as (
    select order_id, sum(amount) as amount
    from {{ ref('stg_payments') }}
    group by order_id
),

joined as (
    select o.order_date, o.status, p.amount
    from orders o
    left join payments p on o.order_id = p.order_id
)

select
    order_date,
    count(*) as order_count,
    sum(amount) as gross_revenue,
    coalesce(sum(case when status not in ('returned', 'return_pending')
                      then amount end), 0) as net_revenue
from joined
group by order_date, status
