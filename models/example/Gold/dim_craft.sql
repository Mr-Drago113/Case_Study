{{ config(materialized='table',schema="open_notify_Gold") }}
SELECT
    ROW_NUMBER() OVER (ORDER BY craft) AS craft_id,
    craft,
    craft_category
FROM FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_SILVER.PEOPLEINSPACE_silver
GROUP BY craft, craft_category
order by craft_id