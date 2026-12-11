{{ config(materialized='table') }}

select
    row_number() over (order by customer_id) as cust_key,
    customer_id, first_name, last_name,  email, phone_number, state
from {{ source('oliver_dw_source', 'customer') }}