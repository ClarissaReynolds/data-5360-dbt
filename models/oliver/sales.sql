{{ config(materialized='table') }}

with fact_sales as (
    select
        cust_key,
        employee_key,
        product_key,
        store_key,
        date_key,
        quantity,
        unit_price,
        dollars_sold
    from {{ ref('fact_sales') }}
),

customer as (
    select
        cust_key,
        customer_id,
        first_name      as customer_first_name,
        last_name       as customer_last_name,
        email           as customer_email,
        phone_number    as customer_phone_number,
        state           as customer_state
    from {{ ref('oliver_dim_customer') }}
),

employee as (
    select
        employee_key,
        employee_id,
        first_name      as employee_first_name,
        last_name       as employee_last_name,
        email           as employee_email,
        phone_number    as employee_phone_number,
        hire_date       as employee_hire_date,
        position        as employee_position
    from {{ ref('oliver_dim_employee') }}
),

product as (
    select
        product_key,
        product_id,
        product_name,
        description     as product_description
    from {{ ref('oliver_dim_product') }}
),

store as (
    select
        store_key,
        store_id,
        store_name,
        street          as store_street,
        city            as store_city,
        state           as store_state
    from {{ ref('oliver_dim_store') }}
),

dates as (
    select
        date_key,
        date_id         as order_date,
        day_of_week     as order_day_of_week,
        month           as order_month,
        quarter         as order_quarter,
        year            as order_year
    from {{ ref('oliver_dim_date') }}
)

select
    -- date
    d.order_date,
    d.order_day_of_week,
    d.order_month,
    d.order_quarter,
    d.order_year,

    -- customer
    c.customer_id,
    c.customer_first_name,
    c.customer_last_name,
    c.customer_email,
    c.customer_phone_number,
    c.customer_state,

    -- employee
    e.employee_id,
    e.employee_first_name,
    e.employee_last_name,
    e.employee_email,
    e.employee_phone_number,
    e.employee_hire_date,
    e.employee_position,

    -- store
    s.store_id,
    s.store_name,
    s.store_street,
    s.store_city,
    s.store_state,

    -- product
    p.product_id,
    p.product_name,
    p.product_description,

    -- measures
    f.quantity,
    f.unit_price,
    f.dollars_sold

from fact_sales f
left join customer c on f.cust_key     = c.cust_key
left join employee e on f.employee_key = e.employee_key
left join product  p on f.product_key  = p.product_key
left join store    s on f.store_key    = s.store_key
left join dates    d on f.date_key     = d.date_key