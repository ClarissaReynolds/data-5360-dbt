select
    p.policy_key,
    c.claimid,
    c.claimdate,
    c.claimamount
from {{ source('insurance_landing', 'claims') }} c
left join {{ ref('dim_policy') }} p
    on c.policyid = p.policyid