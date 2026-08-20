{{ config(materialized='view') }}

select

    order_id,

    cust_id,

    amount::number(10,2) as order_amount

from {{ source('stg_raw','raw_orders') }}