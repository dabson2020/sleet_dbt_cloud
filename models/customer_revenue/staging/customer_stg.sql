
{{config(
    materialized='view',

)}}
select customerid customer_id,
       CONCAT(firstname,' ',lastname) customer_name,
       email,
       phone,
       address,
       city,
       state,
       zipcode zip_code,
       updated_at
from 
        {{ source('customer_analytics_project', 'customers') }}