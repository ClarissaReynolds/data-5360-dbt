with policies as (
    select
        policyid,
        policytype,
        customerid,
        agentid
    from {{ source('insurance_landing', 'policies') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['policyid']) }} as policy_key,
    *
from policies