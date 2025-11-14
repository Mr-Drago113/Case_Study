{{ config(materialized='table',schema="open_notify_SILVER") }}

WITH cleaned AS (
    SELECT
        CAST(fetched_at AS TIMESTAMP) AS fetched_at,
        UPPER(TRIM(craft)) AS craft,
        UPPER(TRIM(craft_category)) AS craft_category,
        TRIM(name) AS astronaut_name,
        CAST(total_people_reported AS INT) AS total_people_reported,
        source,
        FIVETRAN_SYNCED
    FROM FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_BRONZE.PEOPLEINSPACE_BRONZE
    WHERE fivetran_deleted = 'FALSE'
)
, deduped AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY astronaut_name, craft ORDER BY fivetran_synced DESC) AS rn
    FROM cleaned
)
SELECT
    fetched_at,
    craft,
    craft_category,
    astronaut_name,
    total_people_reported,
    source,
    fivetran_synced
FROM deduped
WHERE rn = 1