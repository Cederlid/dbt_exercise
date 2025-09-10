

  create or replace view `evocative-volt-471608-p5`.`raw_data`.`stg_customers_nested`
  OPTIONS()
  as select
  customer_id,
  name,
  email,
  signup_date
from `evocative-volt-471608-p5`.`raw_data`.`excersise_2_customers`;

