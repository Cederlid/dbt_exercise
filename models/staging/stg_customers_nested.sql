select
  customer_id,
  name,
  email,
  signup_date
from {{ source('raw_data', 'excersise_2_customers') }}
