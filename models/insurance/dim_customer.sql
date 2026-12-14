{{ config(
    materialized = 'table',
    schema = 'dw_insurance'
) }}

with db_source as (
    select
        customerid,
        firstname,
        lastname,
        dob,
        address,
        city,
        state,
        zipcode
    from {{ source('insurance_landing', 'customers') }}
)

, cs_interactions_source as (
    select
        trim(customer_first_name) as customer_first_name,
        trim(customer_last_name) as customer_last_name,
        max(customer_email) as customer_email
    from {{ ref('stg_customer_service_interactions') }}
    group by 1, 2
)

, final as (
    select
        db.customerid,
        coalesce(db.firstname, cs.customer_first_name) as firstname,
        coalesce(db.lastname, cs.customer_last_name) as lastname,
        db.dob,
        db.address,
        db.city,
        db.state,
        db.zipcode,
        cs.customer_email
    from db_source db
    full join cs_interactions_source cs
        on lower(trim(db.firstname)) = lower(cs.customer_first_name)
        and lower(trim(db.lastname)) = lower(cs.customer_last_name)
)

select
    {{ dbt_utils.generate_surrogate_key(['firstname', 'lastname']) }} as customer_key,
    *
from final