{{ config(materialized='view') }}

select
    cust_id,
    cust_name,
    address
from {{ source('stg_raw','raw_customer') }}