{{ config(materialized='table',schema="open_notify_Gold") }}
SELECT
    ROW_NUMBER() OVER (ORDER BY astronaut_name) AS astronaut_id,
    astronaut_name
FROM FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_SILVER.PEOPLEINSPACE_silver
group by astronaut_name