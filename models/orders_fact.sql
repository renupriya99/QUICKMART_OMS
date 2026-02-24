{{ config(
    materialized='table',
    transient=false
) }}
select
    o.orderid,
    o.orderdate,
    o.customerid,
    o.employeeid,
    o.storeid,
    o.statuscd,
    o.statusdesc,
    count(distinct o.orderid) as order_count,
    sum(oi.total_price) as revenue,
    o.updated_at

from {{ ref('orders_stg') }} o
inner join {{ ref('orderitems_stg') }} oi
    on o.orderid = oi.orderid

group by
    o.orderid,
    o.orderdate,
    o.customerid,
    o.employeeid,
    o.storeid,
    o.statuscd,
    o.statusdesc,
    o.updated_at