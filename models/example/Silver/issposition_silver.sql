{{ config(materialized='table',schema="open_notify_SILVER") }}
WITH cleaned AS (
    SELECT
        CAST(FETCHED_AT AS TIMESTAMP) AS position_timestamp,
        source,
        message,
        CAST(latitude AS FLOAT) AS latitude,
        CAST(longitude AS FLOAT) AS longitude,
        fivetran_synced AS fivetran_synced
    FROM FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_BRONZE.ISSPOSITION_BRONZE
    WHERE fivetran_deleted = 'FALSE'
      AND latitude IS NOT NULL
      AND longitude IS NOT NULL
)
, deduped AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY position_timestamp ORDER BY fivetran_synced DESC) AS rn
    FROM cleaned
)
SELECT
    position_timestamp,
    source,
    message,
    latitude,
    longitude,
    fivetran_synced
FROM deduped
WHERE rn = 1