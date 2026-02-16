-- Sample staging model for customers
-- Updated to handle schema drift: timezone and nullability changes
select
    customer_id,
    customer_name,
    coalesce(email, 'unknown@example.com') as email, -- Handle new nullability
    created_at::timestamp_ntz as created_at -- Convert timezone-aware to NTZ for consistency
from {{ source('raw_data', 'customers') }}