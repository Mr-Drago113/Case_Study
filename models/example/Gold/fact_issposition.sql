{{ config(materialized='table', schema='open_notify_Gold') }}
SELECT
    position_timestamp,
    latitude,
    longitude,
    source
FROM FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_SILVER.ISSPOSITION_silver