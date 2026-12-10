with source as (
    select * from {{ source('oliver_certs_source', 'employee_certifications') }})

select
    employee_id,    -- use the real key column from step 2; list any other useful columns too
    parse_json(certification_json):certification_name::varchar          as certification_name,
    parse_json(certification_json):certification_cost::number(10,2)     as certification_cost,
    parse_json(certification_json):certification_awarded_date::date     as certification_awarded_date
from source