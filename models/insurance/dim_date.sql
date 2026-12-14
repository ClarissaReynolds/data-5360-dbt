{{ config(
    materialized = 'table',
    schema = 'dw_insurance'
) }}

with dates as (
    select distinct interaction_date as date_key
    from {{ ref('stg_customer_service_interactions') }}
    where interaction_date is not null
)

select
    date_key,
    year(date_key) as year,
    quarter(date_key) as quarter,
    month(date_key) as month,
    monthname(date_key) as month_name,
    day(date_key) as day,
    dayname(date_key) as day_name
from dates