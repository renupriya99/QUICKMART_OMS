{{ config(
    materialized='table',
    transient=false
) }}

select
    os.customerid,
    c.full_name,
    sum(os.order_count) as ordercount,
    sum(os.revenue) as revenue
from 
    {{ ref('orders_fact') }} os 
join
    {{ ref('customers_stg') }} c on os.customerid = c.customerid
group by 
    os.customerid,
    c.full_name
    
