{{ config(materialized='table') }}

select
    row_number() over (order by employee_id) as employee_key,
    employee_id,
    first_name,
    last_name,
    email,
    phone_number,
    hire_date,
    position
from {{ source('oliver_dw_source', 'employee') }}