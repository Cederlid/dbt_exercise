-- models/staging/stg_customers_unnested.sql

WITH raw_data AS (
    SELECT *
    FROM `evocative-volt-471608-p5.raw_data.excersise_1_customers`
),

unnested AS (
    SELECT
        CAST(JSON_EXTRACT_SCALAR(customer, '$.id') AS INT64) AS id,
        JSON_EXTRACT_SCALAR(customer, '$.name') AS name,
        JSON_EXTRACT_SCALAR(customer, '$.email') AS email,
        CAST(JSON_EXTRACT_SCALAR(customer, '$.signup_date') AS DATE) AS signup_date
    FROM raw_data,
    UNNEST(JSON_QUERY_ARRAY(raw_json, '$')) AS customer
)

SELECT *
FROM unnested