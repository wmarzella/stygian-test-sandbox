-- Sample staging model for orders  
-- Updated to handle schema drift: precision changes
select
    order_id,
    customer_id,
    order_date,
    total_amount::number(12,2) as total_amount -- Updated precision to match source
from {{ source('raw_data', 'orders') }}