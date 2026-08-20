{{ config(materialized='table') }}

select
    o.order_id, o.cust_id,
    c.cust_name, o.order_amount
from {{ ref('stg_raw_orders') }} o
left join {{ ref('stg_raw_customer') }} c
  on o.cust_id = c.cust_id